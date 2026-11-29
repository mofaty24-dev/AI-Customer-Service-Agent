# تشغيل مشروع ShopAssist على n8n المجاني (على اللابتوب)

## 1. تثبيت n8n على الجهاز
1. نزّل Node.js نسخة LTS من nodejs.org وسطّبه (Next في كل الخطوات).
2. افتح cmd (مش PowerShell، لأن PowerShell بيرفض الأمر).
3. اكتب: `npx n8n`
4. أول مرة هياخد دقايق يحمّل. لما يخلص افتح المتصفح على: http://localhost:5678
5. اعمل حساب (إيميل وباسورد، دي على جهازك بس).

## 2. مفتاح Gemini المجاني
1. افتح aistudio.google.com وسجّل بجيميلك.
2. اضغط Get API key ثم Create API key وانسخه.
3. في n8n: من القايمة الشمال Credentials ← New ← دور على "Google Gemini (PaLM) API" ← الصق المفتاح ← Save.

## 3. قاعدة البيانات (مجانية من Neon)
1. افتح neon.tech واعمل حساب مجاني (بجيميلك، من غير كارت).
2. اعمل مشروع جديد، وهيديك رابط اتصال (connection string).
3. افتح SQL Editor جوه Neon والصق محتوى ملف 004_sales_agent.sql كله واضغط Run.
4. في n8n: Credentials ← New ← Postgres ← حط بيانات الاتصال من Neon (Host, Database, User, Password، وفعّل SSL) ← Save.

## 4. استيراد الوركفلوهات
1. في n8n من ⋯ فوق ← Import from File ← اختار silence-decoder-gemini.n8n.json.
2. افتح نود "Gemini Chat Model" جواه واختار الـ Gemini credential بتاعك، وبعدين Save وفعّل الوركفلو (Activate من فوق).
3. اعمل Import لملف shopassist-sales-agent.n8n.json.
4. جواه افتح نود "Gemini Chat Model" واختار الـ Gemini credential.
5. افتح نود "Call Silence Decoder" واختار من القايمة وركفلو Silence Decoder.
6. لما يطلب Postgres credential في نودز الأدوات (search_products وغيرها) اختار الـ Postgres credential.
7. Save وبعدين Activate.

## 5. التجربة
1. من cmd تاني (وسيب n8n شغال) شغّل:
```
curl -X POST http://localhost:5678/webhook/sales-agent -H "Content-Type: application/json" -d "{\"message\":\"عايز لابتوب للمذاكرة بأقل من 500 دولار\",\"thread_id\":\"test1\",\"chat_history\":[{\"role\":\"user\",\"content\":\"أهلا\"}]}"
```
2. المفروض يرجع رد فيه output وتحليل.
3. عشان تجرب الـ Silence Decoder ابعت chat_history فيها أكتر من 10 رسائل.

## ملاحظات
- الوركفلوهات كلها شغالة على Gemini المجاني، مفيش أي حاجة مدفوعة.
- ملف Silence Decoder الأصلي بتاع بسملة كان محتاج مفتاح OpenAI مدفوع، فبدّلناه بـ Gemini.
- كل ما تقفل n8n وتفتحه تاني: افتح cmd واكتب `npx n8n` من الأول.
