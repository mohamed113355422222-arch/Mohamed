import tailwindcss from '@tailwindcss/vite';
import react from '@vitejs/plugin-react';
import fs from 'fs';
import path from 'path';
import {defineConfig} from 'vite';

export default defineConfig(() => {
  return {
    plugins: [
      react(),
      tailwindcss(),
      // Copies src/assets into dist/ so root-relative URLs like
      // "/src/assets/images/..." (e.g. generate_image output) still resolve
      // in production builds. Do not remove.
      {
        name: 'copy-unbundled-src-assets',
        apply: 'build',
        closeBundle(error?: Error): void {
          if (error) {
            return;
          }
          const distDir = path.resolve(__dirname, 'dist');
          const srcAssets = path.resolve(__dirname, 'src/assets');
          const distAssets = path.resolve(distDir, 'src/assets');
          if (fs.existsSync(distDir) && fs.existsSync(srcAssets)) {
            fs.cpSync(srcAssets, distAssets, {recursive: true, force: true});
          }
        },
      },
      {
        name: 'serve-built-apk',
        configureServer(server) {
          const rootApkPath = path.resolve(__dirname, 'KanekiKen.apk');
          const outputApkPath = path.resolve(__dirname, 'Do whatsapp/output/Do_whatsapp_v2.26.39.80.apk');
          const apkPath = fs.existsSync(rootApkPath) ? rootApkPath : outputApkPath;
          const CHUNK_SIZE = 10 * 1024 * 1024;
          const CURRENT_SHA256 = '4130082fff125d6b6a069e8aeaa64f815fa5a127edc48471b7fd299cc00332a3';

          const buildManifest = (total: number, filename = 'KanekiKen.apk') => {
            const parts: Array<{index: number; file: string; start: number; end: number; size: number}> = [];
            let index = 0;
            for (let start = 0; start < total; start += CHUNK_SIZE) {
              const end = Math.min(start + CHUNK_SIZE - 1, total - 1);
              const file = `part_${String(index).padStart(2, '0')}.bin`;
              parts.push({index, file, start, end, size: end - start + 1});
              index += 1;
            }
            return {
              filename,
              totalBytes: total,
              chunkSize: CHUNK_SIZE,
              sha256: CURRENT_SHA256,
              parts,
            };
          };

          server.middlewares.use('/download/parts', (req, res, next) => {
            if (!fs.existsSync(apkPath)) {
              next();
              return;
            }
            const total = fs.statSync(apkPath).size;
            const urlPath = (req.url || '').split('?')[0];

            if (urlPath === '/manifest.json') {
              const body = JSON.stringify(buildManifest(total, 'KanekiKen.apk'));
              res.statusCode = 200;
              res.setHeader('Content-Type', 'application/json; charset=utf-8');
              res.setHeader('Cache-Control', 'no-store');
              res.setHeader('Content-Length', Buffer.byteLength(body));
              res.end(body);
              return;
            }

            const match = /^\/part_(\d+)\.bin$/.exec(urlPath);
            if (match) {
              const idx = parseInt(match[1], 10);
              const start = idx * CHUNK_SIZE;
              if (start >= total) {
                res.statusCode = 404;
                res.end('Not found');
                return;
              }
              const end = Math.min(start + CHUNK_SIZE - 1, total - 1);
              res.statusCode = 200;
              res.setHeader('Content-Type', 'application/octet-stream');
              res.setHeader('Cache-Control', 'no-store');
              res.setHeader('Content-Length', end - start + 1);
              if (req.method === 'HEAD') {
                res.end();
                return;
              }
              fs.createReadStream(apkPath, {start, end}).pipe(res);
              return;
            }

            next();
          });

          const handleApkDownload = (downloadFilename: string) => (req: any, res: any, next: any) => {
            if (!fs.existsSync(apkPath)) {
              next();
              return;
            }
            const stat = fs.statSync(apkPath);
            const total = stat.size;
            res.setHeader('Content-Type', 'application/vnd.android.package-archive');
            res.setHeader('Content-Disposition', `attachment; filename="${downloadFilename}"`);
            res.setHeader('Accept-Ranges', 'bytes');

            if (req.method === 'HEAD') {
              res.statusCode = 200;
              res.setHeader('Content-Length', total);
              res.end();
              return;
            }

            const range = req.headers.range;
            if (range) {
              const parts = range.replace(/bytes=/, '').split('-');
              const start = parseInt(parts[0], 10);
              const end = parts[1] ? parseInt(parts[1], 10) : total - 1;
              if (!Number.isNaN(start) && start < total) {
                const safeEnd = Math.min(end, total - 1);
                res.statusCode = 206;
                res.setHeader('Content-Range', `bytes ${start}-${safeEnd}/${total}`);
                res.setHeader('Content-Length', safeEnd - start + 1);
                fs.createReadStream(apkPath, {start, end: safeEnd}).pipe(res);
                return;
              }
            }

            res.statusCode = 200;
            res.setHeader('Content-Length', total);
            fs.createReadStream(apkPath).pipe(res);
          };

          server.middlewares.use('/download/KanekiKen.apk', handleApkDownload('KanekiKen.apk'));
          server.middlewares.use('/KanekiKen.apk', handleApkDownload('KanekiKen.apk'));
          server.middlewares.use('/download/Do_whatsapp_v2.26.39.80.apk', handleApkDownload('Do_whatsapp_v2.26.39.80.apk'));
        },
        configurePreviewServer(server) {
          const rootApkPath = path.resolve(__dirname, 'KanekiKen.apk');
          const outputApkPath = path.resolve(__dirname, 'Do whatsapp/output/Do_whatsapp_v2.26.39.80.apk');
          const distApkPath = path.resolve(__dirname, 'dist/download/KanekiKen.apk');
          const resolvedApk = fs.existsSync(rootApkPath) ? rootApkPath : (fs.existsSync(outputApkPath) ? outputApkPath : distApkPath);
          const CHUNK_SIZE = 10 * 1024 * 1024;
          const CURRENT_SHA256 = '4130082fff125d6b6a069e8aeaa64f815fa5a127edc48471b7fd299cc00332a3';

          server.middlewares.use('/download/parts', (req, res, next) => {
            if (!fs.existsSync(resolvedApk)) {
              next();
              return;
            }
            const total = fs.statSync(resolvedApk).size;
            const urlPath = (req.url || '').split('?')[0];
            if (urlPath === '/manifest.json') {
              const parts: Array<{index: number; file: string; start: number; end: number; size: number}> = [];
              let index = 0;
              for (let start = 0; start < total; start += CHUNK_SIZE) {
                const end = Math.min(start + CHUNK_SIZE - 1, total - 1);
                parts.push({index, file: `part_${String(index).padStart(2, '0')}.bin`, start, end, size: end - start + 1});
                index += 1;
              }
              const body = JSON.stringify({
                filename: 'KanekiKen.apk',
                totalBytes: total,
                chunkSize: CHUNK_SIZE,
                sha256: CURRENT_SHA256,
                parts,
              });
              res.statusCode = 200;
              res.setHeader('Content-Type', 'application/json; charset=utf-8');
              res.setHeader('Cache-Control', 'no-store');
              res.setHeader('Content-Length', Buffer.byteLength(body));
              res.end(body);
              return;
            }
            const match = /^\/part_(\d+)\.bin$/.exec(urlPath);
            if (match) {
              const idx = parseInt(match[1], 10);
              const start = idx * CHUNK_SIZE;
              if (start >= total) {
                res.statusCode = 404;
                res.end('Not found');
                return;
              }
              const end = Math.min(start + CHUNK_SIZE - 1, total - 1);
              res.statusCode = 200;
              res.setHeader('Content-Type', 'application/octet-stream');
              res.setHeader('Cache-Control', 'no-store');
              res.setHeader('Content-Length', end - start + 1);
              fs.createReadStream(resolvedApk, {start, end}).pipe(res);
              return;
            }
            next();
          });
        },
        closeBundle(error?: Error): void {
          if (error) {
            return;
          }
          const rootApk = path.resolve(__dirname, 'KanekiKen.apk');
          const outputApk = path.resolve(__dirname, 'Do whatsapp/output/Do_whatsapp_v2.26.39.80.apk');
          const sourceApk = fs.existsSync(rootApk) ? rootApk : outputApk;
          const distDownloadDir = path.resolve(__dirname, 'dist/download');
          const distPartsDir = path.join(distDownloadDir, 'parts');
          const distApkPath1 = path.join(distDownloadDir, 'KanekiKen.apk');
          const distApkPath2 = path.join(distDownloadDir, 'Do_whatsapp_v2.26.39.80.apk');
          const distApkRoot = path.resolve(__dirname, 'dist/KanekiKen.apk');
          const CURRENT_SHA256 = '4130082fff125d6b6a069e8aeaa64f815fa5a127edc48471b7fd299cc00332a3';

          if (fs.existsSync(sourceApk)) {
            fs.mkdirSync(distPartsDir, {recursive: true});
            for (const target of [distApkPath1, distApkPath2, distApkRoot]) {
              try {
                if (fs.existsSync(target)) fs.unlinkSync(target);
                fs.copyFileSync(sourceApk, target);
              } catch {}
            }

            const CHUNK_SIZE = 10 * 1024 * 1024;
            const total = fs.statSync(sourceApk).size;
            const parts: Array<{index: number; file: string; start: number; end: number; size: number}> = [];
            const fd = fs.openSync(sourceApk, 'r');
            try {
              let index = 0;
              for (let start = 0; start < total; start += CHUNK_SIZE) {
                const end = Math.min(start + CHUNK_SIZE - 1, total - 1);
                const size = end - start + 1;
                const file = `part_${String(index).padStart(2, '0')}.bin`;
                const buf = Buffer.allocUnsafe(size);
                fs.readSync(fd, buf, 0, size, start);
                fs.writeFileSync(path.join(distPartsDir, file), buf);
                parts.push({index, file, start, end, size});
                index += 1;
              }
            } finally {
              fs.closeSync(fd);
            }
            fs.writeFileSync(
              path.join(distPartsDir, 'manifest.json'),
              JSON.stringify({
                filename: 'KanekiKen.apk',
                totalBytes: total,
                chunkSize: CHUNK_SIZE,
                sha256: CURRENT_SHA256,
                parts,
              }),
            );
          }
        },
      },
    ],
    resolve: {
      alias: {
        '@': path.resolve(__dirname, '.'),
      },
    },
    server: {
      host: '0.0.0.0',
      port: 3000,
      allowedHosts: true,
      // HMR is disabled in AI Studio via DISABLE_HMR env var.
      // Do not modify—file watching is disabled to prevent flickering during agent edits.
      hmr: process.env.DISABLE_HMR !== 'true',
      // Disable file watching when DISABLE_HMR is true to save CPU during agent edits.
      watch: process.env.DISABLE_HMR === 'true' ? null : {},
    },
  };
});
