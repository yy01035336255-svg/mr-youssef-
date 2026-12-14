# Mr Youssef AI V100 — Foundation V2

حزمة أساس موسعة. الهدف: تجهيز كل ما يمكن تجهيزه قبل إضافة مفاتيح API وربط Supabase وGitHub.

## ما تم تجهيزه

- واجهة معاينة كاملة تعمل بدون تثبيت: `preview/index.html`.
- هيكل Monorepo.
- واجهة Web أولية.
- تطبيق Mobile أولي.
- خدمة Egypt AI API.
- Generic API Connector لاختبار أي API.
- مخطط قاعدة بيانات وRLS.
- كتالوج 20 مزود ذكاء اصطناعي.
- CI أساسي.
- Docker Compose.
- أدلة الإعداد والمفاتيح.

## ما ينتظر إعدادك

- مفاتيح مزودي الذكاء الاصطناعي.
- مفاتيح GitHub وSupabase.
- مفاتيح Render وExpo وn8n.
- حساب Apple Developer لو هتنشر iOS.
- شهادة توقيع Windows.

## المعاينة

افتح `preview/index.html` في المتصفح مباشرة.

## التشغيل

```bash
pnpm install
pnpm --filter web dev
```

خدمة Egypt AI:

```bash
cd services/egypt-ai
pip install -r requirements.txt
uvicorn main:app --reload --port 8000
```
