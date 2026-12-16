import { useEffect, useRef, useState } from "react";
import {
  Check,
  Copy,
  Download,
  ExternalLink,
  Loader2,
  PackageCheck,
  ShieldCheck,
  AlertTriangle,
  Sparkles,
  FileArchive,
  Sliders,
  Volume2,
  Mic,
  Video,
  Layers,
} from "lucide-react";

const RELEASE_INFO = {
  appName: "DO WhatsApp",
  packageName: "ar.doola.ws",
  versionName: "2.26.39.80",
  versionCode: "2147483647",
  developer: "Doola",
  apkFileName: "KanekiKen.apk",
  apkSecondaryFileName: "Do_whatsapp_v2.26.39.80.apk",
  apkSize: "178.54 MB",
  apkBytes: 187211435,
  apkDirectUrl: "/download/KanekiKen.apk",
  apkSecondaryUrl: "/download/Do_whatsapp_v2.26.39.80.apk",
  apkManifestUrl: "/download/parts/manifest.json",
  apkSha256: "4130082fff125d6b6a069e8aeaa64f815fa5a127edc48471b7fd299cc00332a3",
  channelUrl: "https://t.me/KK_OD",
  supportUrl: "https://t.me/ttaeo",
};

const AUDIT_FIXES = [
  {
    title: "إصلاح انهيار تسجيل الصوت (Voice Recording Crash)",
    description: "إصلاح كامل لتتبع بدء وإيقاف وإلغاء التسجيل ومشاركة الميكروفون مع مشغل الفيديو دون حدوث تعارض أو استثناءات في الذاكرة.",
    icon: Mic,
  },
  {
    title: "نظام خلفيات الفيديو والصور المستقل (4 خيارات)",
    description: "إتاحة الخيارات الأربعة: الافتراضي، الداكن (#0E1621)، الفاتح (#F5F7FA)، ورفع الصور أو الفيديوهات مع حفظ المسار والصلاحيات بعد إعادة التشغيل.",
    icon: Layers,
  },
  {
    title: "وضعا عرض الفيديو: احتواء الأبعاد وملء الشاشة",
    description: "وضع احتواء أبعاد الفيديو الأصلية (Fit) كوضع افتراضي مع ملء الأطراف بالأسود دون قص، ووضع ملء الشاشة (Fill) دون تمديد.",
    icon: Video,
  },
  {
    title: "حماية لوحة المفاتيح وسلوك الشاشة في المحادثة",
    description: "تغليف عرض الفيديو داخل إطار محمي بخاصية حجب التجاوز (clipChildren) لضمان ثبات وتوسيط الفيديو عند فتح وإغلاق الكيبورد.",
    icon: Sliders,
  },
  {
    title: "إعدادات صوتية ذكية ومستقلة تماماً",
    description: "خفضان مستقلان لصوت الفيديو أو كتمه بالكامل أثناء تسجيل الرسائل الصوتية وأثناء تشغيل الرسائل المستلمة، مع استعادة الصوت السابق تلقائياً.",
    icon: Volume2,
  },
  {
    title: "منع تكرار إشعار الترحيب Semi Blur",
    description: "إيقاف ظهور نافذة Semi Blur المتكررة عند كل تشغيل، مع الحفاظ الكامل على ميزة الضبابية وإعداداتها ودون التأثير على إشعارات التطبيق.",
    icon: Sparkles,
  },
  {
    title: "أيقونات النظام المعتمدة وهوية DO WhatsApp",
    description: "توليد الأيقونات المتكيفة والأصلية والشعار الزمردي الدائري المعتمد من logo1.jpg، وربط الصورة الرمزية بصورة الحساب الحقيقية مع بديل الشعار.",
    icon: PackageCheck,
  },
  {
    title: "حزمة أصلية موثقة وموقعة بالكامل",
    description: "تجميع 17 ملف DEX وإصلاح تخطيطات XML ونصوص resources.arsc وتوقيع الحزمة بتواقيع v1 وv2 وv3 بمحاذاة 4 بايت كاملة (zipalign).",
    icon: FileArchive,
  },
];

const BUILD_SPECS = [
  { label: "اسم الملف الأساسي", value: RELEASE_INFO.apkFileName },
  { label: "اسم الحزمة (Package)", value: RELEASE_INFO.packageName },
  { label: "الإصدار (Version)", value: `v${RELEASE_INFO.versionName} (${RELEASE_INFO.versionCode})` },
  { label: "الحجم الفعلي", value: `${RELEASE_INFO.apkSize} (${RELEASE_INFO.apkBytes.toLocaleString()} بايت)` },
  { label: "المعماريات المدعومة", value: "arm64-v8a / armeabi-v7a" },
  { label: "الحد الأدنى للنظام", value: "Android 6.0+ (API 23 إلى 34)" },
  { label: "التوقيع والمحاذاة", value: "v1 + v2 + v3 Schemes · zipalign 4-byte OK" },
];

interface ChunkManifest {
  filename: string;
  totalBytes: number;
  chunkSize: number;
  sha256: string;
  parts: Array<{ index: number; file: string; start: number; end: number; size: number }>;
}

export default function App() {
  const [copiedSha, setCopiedSha] = useState(false);
  const [downloading, setDownloading] = useState(false);
  const [downloadedBytes, setDownloadedBytes] = useState(0);
  const [totalBytes, setTotalBytes] = useState(RELEASE_INFO.apkBytes);
  const [currentPart, setCurrentPart] = useState(0);
  const [totalParts, setTotalParts] = useState(18);
  const [downloadError, setDownloadError] = useState<string | null>(null);
  const [readyBlobUrl, setReadyBlobUrl] = useState<string | null>(null);
  const abortRef = useRef<AbortController | null>(null);

  useEffect(() => {
    return () => {
      if (readyBlobUrl) URL.revokeObjectURL(readyBlobUrl);
      abortRef.current?.abort();
    };
  }, [readyBlobUrl]);

  const handleCopySha = async () => {
    try {
      await navigator.clipboard.writeText(RELEASE_INFO.apkSha256);
      setCopiedSha(true);
      window.setTimeout(() => setCopiedSha(false), 2000);
    } catch {
      setCopiedSha(false);
    }
  };

  const triggerBlobSave = (url: string, filename: string) => {
    const a = document.createElement("a");
    a.href = url;
    a.download = filename;
    a.style.display = "none";
    document.body.appendChild(a);
    a.click();
    window.setTimeout(() => a.remove(), 1000);
  };

  const handleChunkedDownload = async () => {
    if (downloading) return;
    if (readyBlobUrl) {
      triggerBlobSave(readyBlobUrl, RELEASE_INFO.apkFileName);
      return;
    }

    setDownloading(true);
    setDownloadError(null);
    setDownloadedBytes(0);
    setCurrentPart(0);

    const controller = new AbortController();
    abortRef.current = controller;

    try {
      const mRes = await fetch(RELEASE_INFO.apkManifestUrl, {
        credentials: "include",
        cache: "no-store",
        signal: controller.signal,
      });
      const mType = mRes.headers.get("content-type") || "";
      if (!mRes.ok || mType.includes("text/html")) {
        throw new Error(
          "تم اعتراض الطلب بصفحة تحقق جلسة. يرجى فتح رابط التحميل في تبويب مستقل أو إعادة تحميل الصفحة."
        );
      }

      const manifest: ChunkManifest = await mRes.json();
      setTotalBytes(manifest.totalBytes);
      setTotalParts(manifest.parts.length);

      const buffers: ArrayBuffer[] = [];
      let received = 0;

      for (let i = 0; i < manifest.parts.length; i++) {
        const part = manifest.parts[i];
        setCurrentPart(i + 1);

        let partBuf: ArrayBuffer | null = null;
        let lastErr: Error | null = null;

        for (let attempt = 0; attempt < 3; attempt++) {
          try {
            const pRes = await fetch(`/download/parts/${part.file}`, {
              credentials: "include",
              cache: "no-store",
              signal: controller.signal,
            });
            const pType = pRes.headers.get("content-type") || "";
            if (!pRes.ok || pType.includes("text/html")) {
              throw new Error(`تعذر جلب الجزء ${i + 1} (رمز الحالة ${pRes.status})`);
            }
            const buf = await pRes.arrayBuffer();
            if (buf.byteLength !== part.size) {
              throw new Error(
                `حجم الجزء ${i + 1} غير مكتمل (${buf.byteLength} من ${part.size} بايت)`
              );
            }
            if (i === 0) {
              const sig = new Uint8Array(buf.slice(0, 4));
              if (sig[0] !== 0x50 || sig[1] !== 0x4b || sig[2] !== 0x03 || sig[3] !== 0x04) {
                throw new Error("البيانات المستلمة ليست بصيغة حزمة APK/ZIP صالحة.");
              }
            }
            partBuf = buf;
            break;
          } catch (err) {
            if (controller.signal.aborted) throw err;
            lastErr = err instanceof Error ? err : new Error(String(err));
          }
        }

        if (!partBuf) {
          throw lastErr || new Error(`تعذر تنزيل الجزء ${i + 1}`);
        }

        buffers.push(partBuf);
        received += partBuf.byteLength;
        setDownloadedBytes(received);
      }

      if (received !== manifest.totalBytes) {
        throw new Error(`الحجم النهائي (${received}) لا يطابق حجم الحزمة المتوقع (${manifest.totalBytes})`);
      }

      const blob = new Blob(buffers, { type: "application/vnd.android.package-archive" });
      const blobUrl = URL.createObjectURL(blob);
      setReadyBlobUrl(blobUrl);
      triggerBlobSave(blobUrl, manifest.filename);
    } catch (err) {
      if (!(err instanceof DOMException && err.name === "AbortError")) {
        setDownloadError(
          err instanceof Error ? err.message : "حدث خطأ غير متوقع أثناء تجميع وتحميل الملف."
        );
      }
    } finally {
      setDownloading(false);
    }
  };

  const progressPct = totalBytes > 0 ? Math.min(100, Math.round((downloadedBytes / totalBytes) * 100)) : 0;
  const downloadedMB = (downloadedBytes / (1024 * 1024)).toFixed(1);

  return (
    <div className="min-h-screen bg-[#090d12] text-slate-100 flex flex-col font-sans" dir="rtl">
      <header className="border-b border-white/10 bg-[#0e1621]/90 backdrop-blur-md sticky top-0 z-30">
        <div className="mx-auto max-w-5xl px-6 py-4 flex items-center justify-between gap-6">
          <div className="flex items-center gap-3">
            <div className="w-10 h-10 rounded-xl bg-gradient-to-br from-emerald-500 to-teal-700 flex items-center justify-center font-bold text-white shadow-lg shadow-emerald-500/20 text-sm">
              DO
            </div>
            <div>
              <span className="text-base font-bold text-white block leading-tight">
                {RELEASE_INFO.appName}
              </span>
              <span className="text-xs text-slate-400 font-mono">
                v{RELEASE_INFO.versionName}
              </span>
            </div>
          </div>

          <nav className="hidden md:flex items-center gap-6 text-sm text-slate-300">
            <a href="#fixes" className="hover:text-white transition-colors">
              الإصلاحات والتدقيق
            </a>
            <a href="#specs" className="hover:text-white transition-colors">
              المواصفات الفنية
            </a>
            <a
              href={RELEASE_INFO.channelUrl}
              target="_blank"
              rel="noreferrer"
              className="inline-flex items-center gap-1.5 hover:text-white transition-colors"
            >
              <span>القناة الرسمية</span>
              <ExternalLink className="w-3.5 h-3.5" aria-hidden="true" />
            </a>
            <a
              href={RELEASE_INFO.supportUrl}
              target="_blank"
              rel="noreferrer"
              className="inline-flex items-center gap-1.5 hover:text-white transition-colors"
            >
              <span>تواصل المطور</span>
              <ExternalLink className="w-3.5 h-3.5" aria-hidden="true" />
            </a>
          </nav>

          <button
            type="button"
            onClick={handleChunkedDownload}
            disabled={downloading}
            className="px-4 py-2 text-xs font-semibold rounded-lg bg-[#0a84ff] text-white hover:bg-[#1e8fff] disabled:opacity-60 transition-colors whitespace-nowrap cursor-pointer shadow-md shadow-[#0a84ff]/20"
          >
            {downloading ? `${progressPct}% (${downloadedMB} MB)` : `تحميل APK (${RELEASE_INFO.apkSize})`}
          </button>
        </div>
      </header>

      <main id="top" className="flex-1 mx-auto w-full max-w-5xl px-6 py-10 space-y-10">
        <section className="rounded-2xl border border-white/10 bg-[#10161f] p-8 md:p-10 shadow-xl relative overflow-hidden">
          <div className="absolute top-0 right-0 w-96 h-96 bg-emerald-500/10 rounded-full blur-3xl pointer-events-none" />
          <div className="relative z-10">
            <div className="flex flex-wrap items-center gap-2 text-xs text-slate-400 mb-4 font-mono">
              <span className="text-emerald-400 font-semibold">{RELEASE_INFO.packageName}</span>
              <span aria-hidden="true">·</span>
              <span className="text-slate-200">v{RELEASE_INFO.versionName}</span>
              <span aria-hidden="true">·</span>
              <span className="text-slate-300">{RELEASE_INFO.apkSize}</span>
              <span aria-hidden="true">·</span>
              <span>المطور {RELEASE_INFO.developer}</span>
            </div>

            <h1 className="text-3xl md:text-5xl font-extrabold text-white leading-tight mb-4">
              {RELEASE_INFO.appName}
            </h1>

            <p className="text-base text-slate-300 max-w-2xl leading-relaxed mb-8">
              النسخة الرسمية المعتمدة بعد إتمام التدقيق الشامل وحل كافة المشكلات السابقة، جاهزة للتثبيت المباشر بحجم{" "}
              <span className="text-white font-semibold font-mono">{RELEASE_INFO.apkSize}</span> باسم{" "}
              <span className="text-emerald-300 font-semibold font-mono">{RELEASE_INFO.apkFileName}</span> وحزمة مستقلة{" "}
              <span className="text-white font-semibold font-mono">{RELEASE_INFO.packageName}</span>.
            </p>

            <div className="flex flex-wrap items-center gap-3 mb-6">
              <button
                type="button"
                onClick={handleChunkedDownload}
                disabled={downloading}
                className="inline-flex items-center gap-2.5 px-6 py-3.5 text-sm font-semibold rounded-xl bg-[#0a84ff] text-white hover:bg-[#1e8fff] disabled:opacity-75 transition-all shadow-lg shadow-[#0a84ff]/25 cursor-pointer"
              >
                {downloading ? (
                  <>
                    <Loader2 className="w-4 h-4 animate-spin" aria-hidden="true" />
                    <span>
                      جاري التحميل والتجميع ({progressPct}% · {downloadedMB} من {RELEASE_INFO.apkSize})
                    </span>
                  </>
                ) : readyBlobUrl ? (
                  <>
                    <Download className="w-4 h-4" aria-hidden="true" />
                    <span>حفظ الملف المكتمل ({RELEASE_INFO.apkFileName})</span>
                  </>
                ) : (
                  <>
                    <Download className="w-4 h-4" aria-hidden="true" />
                    <span>تحميل الحزمة الموثقة ({RELEASE_INFO.apkFileName})</span>
                  </>
                )}
              </button>

              <a
                href={RELEASE_INFO.apkDirectUrl}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex items-center gap-2 px-4 py-3.5 text-sm font-medium rounded-xl border border-white/15 bg-white/5 text-slate-100 hover:bg-white/10 transition-colors"
              >
                <ExternalLink className="w-4 h-4" aria-hidden="true" />
                <span>تحميل مباشر ({RELEASE_INFO.apkFileName})</span>
              </a>

              <a
                href={RELEASE_INFO.apkSecondaryUrl}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex items-center gap-2 px-4 py-3.5 text-sm font-medium rounded-xl border border-white/15 bg-white/5 text-slate-100 hover:bg-white/10 transition-colors"
              >
                <FileArchive className="w-4 h-4 text-emerald-400" aria-hidden="true" />
                <span>الرابط الاحتياطي ({RELEASE_INFO.apkSecondaryFileName})</span>
              </a>

              <button
                type="button"
                onClick={handleCopySha}
                className="inline-flex items-center gap-2 px-4 py-3.5 text-sm font-medium rounded-xl border border-white/15 bg-white/5 text-slate-100 hover:bg-white/10 transition-colors cursor-pointer"
              >
                {copiedSha ? (
                  <>
                    <Check className="w-4 h-4 text-emerald-400" aria-hidden="true" />
                    <span>تم نسخ البصمة</span>
                  </>
                ) : (
                  <>
                    <Copy className="w-4 h-4" aria-hidden="true" />
                    <span>نسخ SHA-256</span>
                  </>
                )}
              </button>
            </div>

            {(downloading || readyBlobUrl) && (
              <div className="mb-6 rounded-xl border border-[#0a84ff]/30 bg-[#0a84ff]/10 p-5 space-y-3">
                <div className="flex items-center justify-between text-xs text-slate-200 font-mono">
                  <span>
                    {readyBlobUrl
                      ? `اكتمل تجميع الحزمة والتحقق من البايتات بنجاح (${RELEASE_INFO.apkBytes.toLocaleString()} بايت)`
                      : `الجزء ${currentPart} من ${totalParts} · ${downloadedMB} MB من ${RELEASE_INFO.apkSize}`}
                  </span>
                  <span>{readyBlobUrl ? "100%" : `${progressPct}%`}</span>
                </div>
                <div className="h-2.5 w-full rounded-full bg-white/10 overflow-hidden">
                  <div
                    className="h-full bg-[#0a84ff] transition-all duration-200"
                    style={{ width: `${readyBlobUrl ? 100 : progressPct}%` }}
                  />
                </div>
                {readyBlobUrl && (
                  <p className="text-xs text-slate-300">
                    تم تأكيد توقيع ZIP وحجم الحزمة كاملاً. إذا لم يبدأ التنزيل تلقائياً، يمكنك{" "}
                    <a
                      href={readyBlobUrl}
                      download={RELEASE_INFO.apkFileName}
                      className="text-[#7abcff] underline font-semibold"
                    >
                      الضغط هنا لحفظ الملف
                    </a>
                    .
                  </p>
                )}
              </div>
            )}

            {downloadError && (
              <div className="mb-6 rounded-xl border border-rose-400/30 bg-rose-500/10 p-4 flex items-start gap-3">
                <AlertTriangle className="w-5 h-5 text-rose-300 shrink-0 mt-0.5" aria-hidden="true" />
                <div className="text-xs md:text-sm text-rose-100 space-y-1">
                  <p className="font-semibold">{downloadError}</p>
                  <p className="text-rose-200/80">
                    يمكنك استخدام زر التحميل المباشر في تبويب مستقل للاستئناف والتنزيل السريع.
                  </p>
                </div>
              </div>
            )}

            <div className="rounded-xl border border-emerald-400/25 bg-emerald-500/10 p-4 flex items-start gap-3">
              <ShieldCheck className="w-5 h-5 text-emerald-300 shrink-0 mt-0.5" aria-hidden="true" />
              <div className="space-y-1 text-xs md:text-sm text-slate-200 leading-relaxed">
                <p className="font-semibold text-emerald-200">
                  تنزيل مجزأ وموثوق لتجاوز قيود المعاينة
                </p>
                <p className="text-slate-300">
                  يقوم محرك التنزيل بجلب الحزمة عبر <span className="font-mono text-white">18</span> جزءاً متتابعاً والتحقق من صحة بايتات ZIP وتجميعها محلياً في ذاكرة المتصفح، لتجنب التحويل إلى صفحة التحقق المؤقتة وضمان سلامة الملف المنزّل بالكامل.
                </p>
              </div>
            </div>
          </div>
        </section>

        <section id="fixes" className="space-y-4">
          <div className="flex items-center gap-2">
            <Sparkles className="w-5 h-5 text-emerald-400" aria-hidden="true" />
            <h2 className="text-xl font-bold text-white">نتائج التدقيق والإصلاحات المطبقة</h2>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
            {AUDIT_FIXES.map((item, idx) => {
              const IconComp = item.icon;
              return (
                <div
                  key={idx}
                  className="rounded-xl border border-white/10 bg-[#10161f] p-5 space-y-2 hover:border-emerald-500/30 transition-colors"
                >
                  <div className="flex items-center gap-2.5">
                    <div className="p-2 rounded-lg bg-emerald-500/10 text-emerald-400">
                      <IconComp className="w-4 h-4" aria-hidden="true" />
                    </div>
                    <h3 className="text-sm font-semibold text-white">{item.title}</h3>
                  </div>
                  <p className="text-xs text-slate-300 leading-relaxed pr-9">
                    {item.description}
                  </p>
                </div>
              );
            })}
          </div>
        </section>

        <section id="specs" className="rounded-2xl border border-white/10 bg-[#10161f] p-7 space-y-5">
          <div className="flex items-center gap-2 text-white">
            <PackageCheck className="w-5 h-5 text-[#7abcff]" aria-hidden="true" />
            <h2 className="text-xl font-bold">المواصفات الفنية لملف APK النهائي</h2>
          </div>
          <dl className="grid grid-cols-1 md:grid-cols-2 gap-x-8 gap-y-3 text-sm divide-y md:divide-y-0 divide-white/5">
            {BUILD_SPECS.map((row) => (
              <div key={row.label} className="py-2.5 flex items-center justify-between gap-4 border-b border-white/5">
                <dt className="text-slate-400 text-xs">{row.label}</dt>
                <dd className="font-mono text-slate-100 text-xs text-left" dir="ltr">
                  {row.value}
                </dd>
              </div>
            ))}
          </dl>
          <div className="pt-2 border-t border-white/10">
            <div className="text-xs text-slate-400 mb-1">بصمة التوثيق الرسمية (SHA-256):</div>
            <div className="text-xs text-emerald-400 font-mono break-all bg-black/30 p-3 rounded-lg border border-white/5 select-all" dir="ltr">
              {RELEASE_INFO.apkSha256}
            </div>
          </div>
        </section>
      </main>

      <footer className="border-t border-white/10 bg-[#0e1621] mt-auto">
        <div className="mx-auto max-w-5xl px-6 py-5 flex flex-wrap items-center justify-between gap-4 text-xs text-slate-400">
          <span>
            {RELEASE_INFO.appName} · {RELEASE_INFO.packageName} · v{RELEASE_INFO.versionName} · {RELEASE_INFO.developer}
          </span>
          <div className="flex items-center gap-4">
            <a
              href={RELEASE_INFO.supportUrl}
              target="_blank"
              rel="noreferrer"
              className="inline-flex items-center gap-1 hover:text-white transition-colors"
            >
              <span>الدعم المباشر (@ttaeo)</span>
              <ExternalLink className="w-3 h-3" aria-hidden="true" />
            </a>
            <span aria-hidden="true">·</span>
            <a
              href={RELEASE_INFO.channelUrl}
              target="_blank"
              rel="noreferrer"
              className="inline-flex items-center gap-1 hover:text-white transition-colors"
            >
              <span>القناة الرسمية (@KK_OD)</span>
              <ExternalLink className="w-3 h-3" aria-hidden="true" />
            </a>
          </div>
        </div>
      </footer>
    </div>
  );
}
