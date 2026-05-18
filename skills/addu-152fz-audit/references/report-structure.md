# Report Structure

Write the report in Russian. It should be suitable for PDF and as a commercial proposal.

Keep the report light and easy to scan. Prefer short paragraphs, cards, and compact tables. Avoid dense legal prose and long multi-column tables.

The report should sell the problem clearly to a business owner: 152-FZ risks are not abstract legal theory; the site collects leads, and visible gaps can usually be fixed quickly without redesign.

Important separation:

- The PDF/HTML contains only the client audit and commercial proposal.
- The manager email is returned after the report as a separate chat block titled `Письмо менеджеру`.
- Never include the manager email inside the PDF/HTML.

## 1. Cover

Include:

- Addu logo;
- title: `Аудит сайта по требованиям 152-ФЗ`;
- audited site URL;
- date;
- short subtitle: `Техническая проверка открытой части сайта и план доработок`.

## 2. Why This Matters

Start with a short business intro before findings.

Must include:

- from 2025, administrative fines for personal data violations increased;
- a site that collects forms, calls, orders, registrations, subscriptions, or cookies should visibly have correct documents and consent mechanics;
- this audit checks the public site layer: documents, forms, consent, cookies, external widgets, and visible legal links.

Use this compact penalty block:

```text
Почему это важно

С 2025 года штрафы за нарушения в области персональных данных стали заметно выше. Для юридических лиц по ст. 13.11 КоАП РФ возможны, в частности:
- до 300 000 ₽ — за невыполнение или несвоевременное выполнение обязанности уведомить Роскомнадзор о намерении обрабатывать персональные данные;
- до 700 000 ₽ — за обработку персональных данных без надлежащего согласия, когда оно требуется;
- до 15 000 000 ₽ — за утечку обычных персональных данных в крупном объёме;
- до 20 000 000 ₽ — за утечку биометрических персональных данных;
- до 500 000 000 ₽ — в отдельных повторных случаях с оборотными штрафами.
```

Keep this block factual and not alarmist. It should explain why the audit matters, not replace legal advice.

Then explain the practical website requirements:

- separate `Политика обработки персональных данных`;
- separate `Согласие на обработку персональных данных`;
- consent and links near every form;
- separate consent for advertising/newsletters when relevant;
- cookie notice and disclosure of analytics/external services;
- stable footer links to legal documents.

For HTML reports, wrap the penalty paragraph in `<section class="penalty-block">...</section>` and the practical requirements in `<ul class="checklist">...</ul>`.

## 3. Executive Summary

2-4 short paragraphs, plus three compact summary values:

- what was checked;
- overall status;
- most important risks;
- work scope in hours.

Summary values:

- `Статус`: e.g. `Высокий риск: базовые требования не закрыты`;
- `Что это значит`: e.g. `сайт собирает ПД, но ключевые документы/ссылки/согласия оформлены неполно`;
- `Объём работ`: e.g. `6 часов`.

Do not put price in top summary cards. Price appears near the end in the commercial proposal section.

Status labels:

- `Высокий риск: базовые требования не закрыты`;
- `Средний риск: оформление начато, нужна доработка`;
- `Низкий риск: остались точечные правки`;
- `Требуется ручная проверка`.

Example tone:

`В открытой части сайта мы нашли несколько моментов, которые лучше поправить до того, как формы продолжат собирать заявки. Основные доработки технические: документы, ссылки, чекбоксы и cookie-уведомление.`

## 4. What We Checked

Bulleted list:

- pages;
- forms;
- documents;
- cookie/analytics;
- widgets;
- mobile if checked.

## 5. Findings

Prefer finding cards. Use a table only if there are many small findings.

Each finding card should have:

- priority;
- area;
- what was found;
- why it matters;
- what to fix;
- estimate.

Card format:

```text
Приоритет: Важно
Зона: Форма "Заказать звонок"
Что увидели: форма собирает имя и телефон, но рядом нет отдельной ссылки на согласие.
Почему важно: пользователь передаёт персональные данные, а согласие должно быть оформлено отдельно.
Что поправить: добавить отдельный checkbox и ссылки на политику и согласие.
Оценка: 15 минут / 625 ₽
```

For HTML reports, use this structure:

```html
<section>
  <h2>Что нашли</h2>
  <div class="findings">
    <article class="finding">
      <div class="finding-head">
        <div class="finding-title">Форма "Заказать звонок"</div>
        <span class="badge important">Важно</span>
      </div>
      <p><strong>Что увидели:</strong> форма собирает имя и телефон, но рядом нет отдельной ссылки на согласие.</p>
      <p><strong>Что поправить:</strong> добавить checkbox и ссылки на политику и согласие.</p>
      <p class="muted">Оценка: 15 минут / 625 ₽</p>
    </article>
  </div>
</section>
```

Priorities:

- `Критично`;
- `Важно`;
- `Рекомендуется`;
- `Требует ручной проверки`.

## 6. Work Plan and Fixed Commercial Offer

Use a simple table:

| Work | Why needed | Estimate | Cost |

Calculate at `2500 ₽/час`.

Show:

- exact total hours;
- exact fixed cost;
- note that the price covers the listed technical scope.

Do not give a range in the commercial offer. If a range was considered internally, choose a fixed quote by rounding the expected scope to a practical number of hours.

Example:

```text
Фиксированная стоимость работ по перечисленному объёму: 15 000 ₽.
Срок выполнения: 1-2 рабочих дня после получения доступов и информации для документов.
```

If there are manual/legal review items, list them separately and do not include them in the technical budget.

For HTML reports, put the total into:

```html
<div class="total">
  <span>Фиксированная стоимость работ по перечисленному объёму</span>
  <strong>15 000 ₽</strong>
</div>
```

## 7. Recommended Next Step

Short CTA:

`Мы можем закрыть все перечисленные технические правки удалённо: согласуем договор, запросим доступы к сайту и информацию для документов, подготовим тексты политики/согласия, внесём изменения в формы, footer и cookie-уведомление, после чего повторно проверим сайт.`

Do not offer an ongoing support contract in this report. This report sells the concrete 152-FZ fix package only.

## 8. Contacts

Add a clear contact block:

```text
Контакт по проекту

Иван Меньшов
Исполнительный директор интернет-агентства Addu.ru
Телефон: +7 (495) 150-32-00
Email: sales@addu.ru
```

## 9. Normative Basis

Keep this short. Mention:

- Federal Law N 152-FZ `О персональных данных`;
- Federal Law N 156-FZ of 24.06.2025, effective from 01.09.2025 for separate personal data consent;
- Roskomnadzor recommendations for operator policy and data minimization.

Do not make the normative section longer than the findings or work plan.

Also mention KoAP Article 13.11 only in relation to administrative fines. Keep it concise.

## 10. Legal Disclaimer

Insert `references/legal-disclaimer.md`.

## 11. Separate Chat Block: Manager Email

After the report/PDF/HTML, provide a separate short email in chat. This block must not be included in the report file.

```text
Письмо менеджеру

Тема: Аудит 152-ФЗ по сайту {domain}

Добрый день!

Подготовили бесплатный аудит открытой части сайта по требованиям 152-ФЗ. Во вложении PDF: основные находки, что стоит поправить, и ориентир по трудозатратам.

Ключевые моменты в основном технические: документы, ссылки у форм, согласия и cookies. В отчёте указали фиксированную стоимость работ по перечисленному объёму.

Если удобно, можем созвониться на 15 минут, пройтись по пунктам и согласовать запуск работ.
```

## Final Report Quality

Before returning the report, verify:

- it can stand alone as a PDF attachment;
- it has no internal-only language like `lead`, `outreach`, `hard_fail`;
- it does not include the manager email;
- it does not overstate legal conclusions;
- the estimate table is easy to scan;
- it contains a fixed price, not a range;
- the final next step is a concrete 152-FZ fix package, not ongoing website support.
