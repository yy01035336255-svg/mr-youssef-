import './globals.css';

export const metadata = {
  title: 'Mr Youssef AI',
  description: 'منصة إدارة وتطوير وتشغيل المشروعات بالوكلاء',
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="ar" dir="rtl">
      <body>{children}</body>
    </html>
  );
}
