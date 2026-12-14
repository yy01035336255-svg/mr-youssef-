# دليل الإعداد

## 1. Supabase

1. أنشئ مشروع Supabase.
2. نفّذ ملفات `supabase/migrations` بالترتيب.
3. أضف المتغيرات:

```
NEXT_PUBLIC_SUPABASE_URL=
NEXT_PUBLIC_SUPABASE_ANON_KEY=
SUPABASE_SERVICE_ROLE_KEY=
```

لا تضع `SERVICE_ROLE_KEY` في أي كود واجهة.

## 2. GitHub

أنشئ Personal Access Token بصلاحيات محدودة:

- `repo`
- `workflow`

أضفه في الخادم فقط:

```
GITHUB_TOKEN=
```

## 3. Egypt AI

```
EGYPT_AI_API_URL=http://localhost:8000
EGYPT_AI_API_KEY=
```

## 4. النشر

```
RENDER_API_KEY=
EXPO_TOKEN=
```

## 5. الأتمتة

```
N8N_API_KEY=
APPIUM_SERVER_URL=
```

## 6. اختبار الاتصال

بعد إضافة أي مفتاح، استخدم صفحة إضافة API أو endpoint الاختبار. لا تتفعل أي أداة قبل نجاح الاختبار.
