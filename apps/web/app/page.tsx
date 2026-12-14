'use client';
import { useState } from 'react';

const sections = [
  'لوحة القيادة','الوكلاء والمهام','المشروعات','تطوير البرمجيات','GitHub','قواعد البيانات','الأدوات وAPIs','الذكاء الاصطناعي','الأتمتة','التعلم والذاكرة','المراقبة','الأمان','المستخدمون','الملفات','الإشعارات','النسخ الاحتياطي','الإعدادات','Egypt AI','أتمتة API','أتمتة التطبيقات','السيرفرات','الاستضافة','المكتبات','النشر','مراجعة الكود','الثغرات','بناء APK','الفكرة','إضافة API','مساحات العمل'
];

export default function Home() {
  const [menu, setMenu] = useState(false);
  return (
    <main className="shell">
      <header className="topbar">
        <button onClick={() => setMenu(!menu)} aria-label="القائمة">☰</button>
        <div><strong>Mr Youssef AI</strong><span className="badge">V100</span></div>
        <span>👤</span>
      </header>
      {menu && (
        <aside className="drawer">
          <h3>مجمع الخانات</h3>
          <div className="grid">
            {sections.map((s) => <button key={s} className="chip">{s}</button>)}
          </div>
          <button className="chip">الإعدادات</button>
        </aside>
      )}
      <section className="chat">
        <div className="message">أهلاً. أنا Egypt AI. اختر خانة من مجمع الخانات أو اكتب أمرك.</div>
      </section>
      <footer className="composer">
        <button>＋</button>
        <input placeholder="اكتب أمرك..." />
        <button>🎙</button>
        <button>➤</button>
      </footer>
    </main>
  );
}
