<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
  <meta name="theme-color" content="#0f4c81" />
  <meta name="mobile-web-app-capable" content="yes" />
  <meta name="apple-mobile-web-app-capable" content="yes" />
  <title>مراسلات الشركة</title>
  <style>
    :root {
      --primary: #0f4c81;
      --primary-dark: #093256;
      --accent: #0ea5e9;
      --bg: #eef2f6;
      --surface: #ffffff;
      --text: #1e293b;
      --muted: #64748b;
      --border: #e2e8f0;
      --msg-out: #dcf8c6;
      --msg-in: #ffffff;
      --success: #16a34a;
      --danger: #dc2626;
    }

    * {
      box-sizing: border-box;
      -webkit-tap-highlight-color: transparent;
    }

    body {
      margin: 0;
      font-family: system-ui, -apple-system, "Segoe UI", Tahoma, Arial, sans-serif;
      background: var(--bg);
      color: var(--text);
      height: 100dvh;
      display: flex;
      flex-direction: column;
      overflow: hidden;
    }

    .screen {
      display: none;
      flex: 1;
      height: 100dvh;
      width: 100%;
      flex-direction: column;
      overflow: hidden;
    }

    .screen.active {
      display: flex;
    }

    /* شاشة تسجيل الدخول */
    .login-wrap {
      flex: 1;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 20px;
      background: linear-gradient(160deg, var(--primary) 0%, var(--primary-dark) 100%);
    }

    .login-card {
      background: var(--surface);
      width: 100%;
      max-width: 410px;
      border-radius: 18px;
      padding: 24px;
      box-shadow: 0 20px 45px rgba(0, 0, 0, 0.22);
    }

    .brand-header {
      text-align: center;
      margin-bottom: 20px;
    }

    .brand-badge {
      width: 60px;
      height: 60px;
      margin: 0 auto 10px;
      border-radius: 16px;
      background: var(--primary);
      color: #fff;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 26px;
      font-weight: 700;
    }

    .brand-header h1 {
      margin: 0;
      font-size: 22px;
      color: var(--primary-dark);
    }

    .brand-header p {
      margin: 4px 0 0;
      font-size: 13px;
      color: var(--muted);
    }

    .field {
      margin-bottom: 14px;
    }

    .field label {
      display: block;
      font-size: 13px;
      font-weight: 600;
      margin-bottom: 6px;
      color: var(--text);
    }

    .field input,
    .field select {
      width: 100%;
      padding: 12px 14px;
      border: 1.5px solid var(--border);
      border-radius: 10px;
      font-size: 15px;
      font-family: inherit;
      background: #f8fafc;
      color: var(--text);
      outline: none;
    }

    .field input:focus,
    .field select:focus {
      border-color: var(--primary);
      background: #fff;
    }

    .btn {
      width: 100%;
      padding: 12px 16px;
      border: none;
      border-radius: 10px;
      font-size: 15px;
      font-weight: 700;
      font-family: inherit;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
    }

    .btn-primary {
      background: var(--primary);
      color: #fff;
    }

    .btn-primary:active {
      background: var(--primary-dark);
    }

    .btn-secondary {
      background: #e2e8f0;
      color: var(--text);
      margin-top: 10px;
      font-size: 13px;
      padding: 10px;
    }

    .error-box {
      display: none;
      background: #fef2f2;
      color: var(--danger);
      border: 1px solid #fecaca;
      padding: 10px 12px;
      border-radius: 10px;
      font-size: 13px;
      margin-bottom: 14px;
    }

    /* الشريط العلوي */
    .topbar {
      background: var(--primary);
      color: #fff;
      padding: 12px 14px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 8px;
      flex-shrink: 0;
    }

    .topbar-title {
      display: flex;
      flex-direction: column;
    }

    .topbar-title strong {
      font-size: 16px;
    }

    .topbar-title span {
      font-size: 11px;
      opacity: 0.9;
    }

    .topbar-actions {
      display: flex;
      align-items: center;
      gap: 6px;
    }

    .icon-btn {
      background: rgba(255, 255, 255, 0.16);
      color: #fff;
      border: none;
      border-radius: 8px;
      padding: 7px 10px;
      font-size: 12px;
      font-family: inherit;
      cursor: pointer;
    }

    .icon-btn:active {
      background: rgba(255, 255, 255, 0.28);
    }

    /* التبويبات */
    .tabs {
      display: flex;
      background: var(--surface);
      border-bottom: 1px solid var(--border);
      flex-shrink: 0;
    }

    .tab-btn {
      flex: 1;
      padding: 11px 8px;
      border: none;
      background: transparent;
      font-family: inherit;
      font-size: 13px;
      font-weight: 700;
      color: var(--muted);
      border-bottom: 3px solid transparent;
      cursor: pointer;
    }

    .tab-btn.active {
      color: var(--primary);
      border-bottom-color: var(--primary);
    }

    /* شريط البحث */
    .search-wrap {
      padding: 8px 10px 4px;
      background: var(--bg);
      flex-shrink: 0;
    }

    .search-input {
      width: 100%;
      padding: 10px 13px;
      border: 1.5px solid var(--border);
      border-radius: 10px;
      font-size: 14px;
      font-family: inherit;
      background: var(--surface);
      color: var(--text);
      outline: none;
    }

    .search-input:focus {
      border-color: var(--primary);
    }

    /* القوائم */
    .list-panel {
      flex: 1;
      overflow-y: auto;
      padding: 8px 10px 12px;
    }

    .section-label {
      font-size: 12px;
      font-weight: 700;
      color: var(--muted);
      padding: 6px 8px;
    }

    .chat-item {
      background: var(--surface);
      border-radius: 12px;
      padding: 12px 14px;
      margin-bottom: 8px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 10px;
      cursor: pointer;
      border: 1px solid var(--border);
    }

    .chat-item:active {
      background: #f1f5f9;
    }

    .chat-meta {
      display: flex;
      flex-direction: column;
      gap: 3px;
      min-width: 0;
      flex: 1;
    }

    .chat-name {
      font-weight: 700;
      font-size: 14px;
      display: flex;
      align-items: center;
      gap: 6px;
    }

    .chat-sub {
      font-size: 12px;
      color: var(--muted);
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }

    .status-dot {
      width: 9px;
      height: 9px;
      border-radius: 50%;
      background: var(--success);
      display: inline-block;
      flex-shrink: 0;
    }

    .badge-count {
      background: var(--primary);
      color: #fff;
      font-size: 11px;
      font-weight: 700;
      padding: 2px 8px;
      border-radius: 999px;
    }

    /* نافذة المحادثة */
    .chat-header {
      background: var(--primary);
      color: #fff;
      padding: 10px 12px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 8px;
      flex-shrink: 0;
    }

    .chat-header-right {
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .back-btn {
      background: rgba(255, 255, 255, 0.18);
      color: #fff;
      border: none;
      border-radius: 8px;
      padding: 6px 10px;
      font-family: inherit;
      font-size: 13px;
      cursor: pointer;
    }

    .chat-search-bar {
      background: var(--surface);
      border-bottom: 1px solid var(--border);
      padding: 6px 10px;
      flex-shrink: 0;
    }

    .messages-area {
      flex: 1;
      overflow-y: auto;
      padding: 14px;
      display: flex;
      flex-direction: column;
      gap: 10px;
      background: #e8eef5;
    }

    .msg-bubble {
      max-width: 82%;
      padding: 10px 12px;
      border-radius: 14px;
      font-size: 14px;
      line-height: 1.5;
      box-shadow: 0 1px 2px rgba(0, 0, 0, 0.08);
      word-break: break-word;
    }

    .msg-out {
      align-self: flex-start;
      background: var(--msg-out);
      border-bottom-right-radius: 4px;
    }

    .msg-in {
      align-self: flex-end;
      background: var(--msg-in);
      border-bottom-left-radius: 4px;
    }

    .msg-sender {
      font-size: 11px;
      font-weight: 700;
      color: var(--primary);
      margin-bottom: 3px;
    }

    .msg-time {
      font-size: 10px;
      color: var(--muted);
      margin-top: 4px;
      text-align: left;
    }

    .msg-img {
      max-width: 100%;
      max-height: 240px;
      border-radius: 8px;
      display: block;
      margin-top: 6px;
    }

    .file-card {
      margin-top: 6px;
      background: rgba(15, 76, 129, 0.08);
      border: 1px solid rgba(15, 76, 129, 0.2);
      border-radius: 8px;
      padding: 8px 10px;
      font-size: 12px;
    }

    .file-card a {
      color: var(--primary-dark);
      font-weight: 700;
      text-decoration: none;
    }

    .composer {
      background: var(--surface);
      border-top: 1px solid var(--border);
      padding: 8px 10px;
      display: flex;
      align-items: center;
      gap: 6px;
      flex-shrink: 0;
    }

    .composer input[type="text"] {
      flex: 1;
      border: 1.5px solid var(--border);
      border-radius: 20px;
      padding: 10px 14px;
      font-size: 14px;
      font-family: inherit;
      outline: none;
    }

    .composer input[type="text"]:focus {
      border-color: var(--primary);
    }

    .attach-btn,
    .send-btn {
      border: none;
      border-radius: 50%;
      width: 40px;
      height: 40px;
      display: flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      font-size: 16px;
      flex-shrink: 0;
    }

    .attach-btn {
      background: #e2e8f0;
      color: var(--text);
    }

    .send-btn {
      background: var(--primary);
      color: #fff;
    }

    /* لوحة الإعدادات والنسخ الاحتياطي */
    .info-card {
      background: var(--surface);
      border-radius: 12px;
      padding: 14px;
      margin-bottom: 12px;
      border: 1px solid var(--border);
      font-size: 13px;
      line-height: 1.65;
    }

    .info-card h3 {
      margin: 0 0 8px;
      font-size: 15px;
      color: var(--primary-dark);
    }

    .toast {
      position: fixed;
      bottom: 72px;
      left: 50%;
      transform: translateX(-50%);
      background: #0f172a;
      color: #fff;
      padding: 9px 16px;
      border-radius: 999px;
      font-size: 12px;
      z-index: 999;
      display: none;
      white-space: nowrap;
    }
  </style>
</head>
<body>

  <!-- 1. شاشة تسجيل الدخول -->
  <section id="loginScreen" class="screen active">
    <div class="login-wrap">
      <div class="login-card">
        <div class="brand-header">
          <div class="brand-badge">م</div>
          <h1>مراسلات الشركة</h1>
          <p>نظام المراسلة الداخلية الآمن للموظفين</p>
        </div>

        <div id="loginError" class="error-box"></div>

        <form id="loginForm">
          <div class="field">
            <label for="empName">الاسم الكامل للموظف</label>
            <input id="empName" type="text" placeholder="مثال: أحمد محمود" required />
          </div>

          <div class="field">
            <label for="empPhone">رقم الهاتف</label>
            <input id="empPhone" type="tel" placeholder="مثال: 0991234567" required />
          </div>

          <div class="field">
            <label for="empDept">القسم</label>
            <select id="empDept">
              <option value="الإدارة العامة">الإدارة العامة</option>
              <option value="المبيعات والتسويق">المبيعات والتسويق</option>
              <option value="الدعم الفني">الدعم الفني</option>
              <option value="الموارد البشرية">الموارد البشرية</option>
              <option value="المالية والمحاسبة">المالية والمحاسبة</option>
            </select>
          </div>

          <div class="field">
            <label for="companyCode">رمز الشركة السري</label>
            <input id="companyCode" type="password" placeholder="••••••••" autocomplete="off" required />
          </div>

          <button type="submit" class="btn btn-primary">دخول إلى مراسلات الشركة</button>
        </form>
      </div>
    </div>
  </section>

  <!-- 2. الشاشة الرئيسية للمحادثات -->
  <section id="mainScreen" class="screen">
    <header class="topbar">
      <div class="topbar-title">
        <strong>مراسلات الشركة</strong>
        <span id="currentUserInfo"></span>
      </div>
      <div class="topbar-actions">
        <button id="soundToggleBtn" class="icon-btn" type="button" title="الصوت">🔊 صوت</button>
        <button id="testSoundBtn" class="icon-btn" type="button" title="اختبار نغمة">🔔 تنبيه</button>
        <button id="logoutBtn" class="icon-btn" type="button">خروج</button>
      </div>
    </header>

    <nav class="tabs">
      <button class="tab-btn active" data-tab="chatsTab" type="button">المحادثات والأقسام</button>
      <button class="tab-btn" data-tab="onlineTab" type="button">المتصلون (<span id="onlineCount">0</span>)</button>
      <button class="tab-btn" data-tab="toolsTab" type="button">الحفظ والربط</button>
    </nav>

    <div id="mainSearchWrap" class="search-wrap">
      <input
        id="mainSearchInput"
        class="search-input"
        type="search"
        placeholder="ابحث عن قسم أو موظف أو رسالة..."
        autocomplete="off"
      />
    </div>

    <!-- تبويب المحادثات والأقسام -->
    <div id="chatsTab" class="list-panel">
      <div class="section-label">مجموعات الأقسام</div>
      <div id="deptList"></div>

      <div class="section-label">المحادثات الفردية مع الموظفين</div>
      <div id="dmList"></div>
    </div>

    <!-- تبويب الموظفين المتصلين -->
    <div id="onlineTab" class="list-panel" style="display:none;">
      <div class="section-label">الموظفون المتصلون حالياً</div>
      <div id="onlineList"></div>
    </div>

    <!-- تبويب الحفظ والنسخ الاحتياطي والربط -->
    <div id="toolsTab" class="list-panel" style="display:none;">
      <div class="info-card">
        <h3>حالة الربط بقاعدة البيانات السحابية</h3>
        <p id="cloudStatusText">الوضع المحلي مفعل حالياً. أضف بيانات Firebase في كود الربط بالأسفل لتفعيل المزامنة الحية بين كل الأجهزة.</p>
      </div>

      <div class="info-card">
        <h3>حفظ الرسائل وعدم ضياعها</h3>
        <p>يتم حفظ الرسائل والصور والملفات تلقائياً على جهازك وفي قناة المزامنة الفورية بين التبويبات المفتوحة على نفس المتصفح، وعند ربط قاعدة البيانات السحابية تُحفظ مباشرة في القاعدة.</p>
        <button id="exportBtn" class="btn btn-primary" type="button">تصدير نسخة احتياطية (JSON)</button>
        <button id="importTriggerBtn" class="btn btn-secondary" type="button">استيراد نسخة احتياطية</button>
        <input id="importFileInput" type="file" accept=".json,application/json" style="display:none;" />
      </div>
    </div>
  </section>

  <!-- 3. شاشة المحادثة النشطة -->
  <section id="chatScreen" class="screen">
    <header class="chat-header">
      <div class="chat-header-right">
        <button id="backToMainBtn" class="back-btn" type="button">← رجوع</button>
        <div>
          <div id="activeChatTitle" style="font-weight:700;font-size:15px;"></div>
          <div id="activeChatSub" style="font-size:11px;opacity:0.9;"></div>
        </div>
      </div>
    </header>

    <div class="chat-search-bar">
      <input
        id="chatSearchInput"
        class="search-input"
        type="search"
        placeholder="ابحث داخل هذه المحادثة..."
        autocomplete="off"
      />
    </div>

    <div id="messagesArea" class="messages-area"></div>

    <form id="composerForm" class="composer">
      <button id="attachFileBtn" class="attach-btn" type="button" title="إرفاق صورة أو ملف">📎</button>
      <input id="fileInput" type="file" style="display:none;" />
      <input id="msgInput" type="text" placeholder="اكتب رسالتك هنا..." autocomplete="off" />
      <button class="send-btn" type="submit" title="إرسال">➤</button>
    </form>
  </section>

  <div id="toast" class="toast"></div>

  <script>
    (function () {
      // =========================================================
      // إعدادات قاعدة البيانات السحابية (Firebase Firestore)
      // ضع بيانات مشروعك هنا لتفعيل المزامنة السحابية بين الأجهزة
      // =========================================================
      const FIREBASE_CONFIG = {
        apiKey: "",
        authDomain: "",
        projectId: "",
        storageBucket: "",
        messagingSenderId: "",
        appId: ""
      };
      const FIRESTORE_COLLECTION = "company_messenger_state";
      const FIRESTORE_DOC_ID = "main_workspace";

      // رمز التحقق السري للشركة
      const SECRET_CODE = "123";
      const STORAGE_KEY = "company_messenger_state_v1";
      const CHANNEL_NAME = "company_messenger_live_channel";

      const DEPARTMENTS = [
        { id: "dept_general", name: "الإدارة العامة", desc: "تعميمات وقرارات الإدارة لجميع الموظفين" },
        { id: "dept_sales", name: "المبيعات والتسويق", desc: "متابعة العملاء والعروض والحملات" },
        { id: "dept_support", name: "الدعم الفني", desc: "بلاغات الأعطال والصيانة والمتابعة التقنية" },
        { id: "dept_hr", name: "الموارد البشرية", desc: "الدوام والإجازات وشؤون الموظفين" },
        { id: "dept_finance", name: "المالية والمحاسبة", desc: "الفواتير والرواتب والحسابات" }
      ];

      const DEFAULT_EMPLOYEES = [
        { phone: "0990000001", name: "إدارة العمليات", dept: "الإدارة العامة", online: true },
        { phone: "0990000002", name: "سارة الخطيب", dept: "الموارد البشرية", online: true },
        { phone: "0990000003", name: "سامر الديب", dept: "الدعم الفني", online: true }
      ];

      let memoryStore = loadInitialState();
      let currentUser = memoryStore.currentUser || null;
      let activeChat = null;
      let soundEnabled = memoryStore.soundEnabled !== false;
      let audioCtx = null;
      let cloudDocRef = null;
      let cloudSetDoc = null;
      let isApplyingCloudUpdate = false;
      const bc = ("BroadcastChannel" in window) ? new BroadcastChannel(CHANNEL_NAME) : null;

      // عناصر الواجهة
      const loginScreen = document.getElementById("loginScreen");
      const mainScreen = document.getElementById("mainScreen");
      const chatScreen = document.getElementById("chatScreen");
      const loginForm = document.getElementById("loginForm");
      const loginError = document.getElementById("loginError");
      const empNameInput = document.getElementById("empName");
      const empPhoneInput = document.getElementById("empPhone");
      const empDeptInput = document.getElementById("empDept");
      const companyCodeInput = document.getElementById("companyCode");

      const currentUserInfo = document.getElementById("currentUserInfo");
      const mainSearchWrap = document.getElementById("mainSearchWrap");
      const mainSearchInput = document.getElementById("mainSearchInput");
      const chatSearchInput = document.getElementById("chatSearchInput");
      const deptList = document.getElementById("deptList");
      const dmList = document.getElementById("dmList");
      const onlineList = document.getElementById("onlineList");
      const onlineCount = document.getElementById("onlineCount");
      const cloudStatusText = document.getElementById("cloudStatusText");

      const activeChatTitle = document.getElementById("activeChatTitle");
      const activeChatSub = document.getElementById("activeChatSub");
      const messagesArea = document.getElementById("messagesArea");
      const composerForm = document.getElementById("composerForm");
      const msgInput = document.getElementById("msgInput");
      const attachFileBtn = document.getElementById("attachFileBtn");
      const fileInput = document.getElementById("fileInput");
      const backToMainBtn = document.getElementById("backToMainBtn");
      const logoutBtn = document.getElementById("logoutBtn");
      const soundToggleBtn = document.getElementById("soundToggleBtn");
      const testSoundBtn = document.getElementById("testSoundBtn");
      const exportBtn = document.getElementById("exportBtn");
      const importTriggerBtn = document.getElementById("importTriggerBtn");
      const importFileInput = document.getElementById("importFileInput");
      const toastEl = document.getElementById("toast");

      function showToast(text) {
        toastEl.textContent = text;
        toastEl.style.display = "block";
        clearTimeout(showToast._t);
        showToast._t = setTimeout(() => {
          toastEl.style.display = "none";
        }, 2400);
      }

      function hasFirebaseConfig() {
        return Boolean(FIREBASE_CONFIG.apiKey && FIREBASE_CONFIG.projectId);
      }

      function loadInitialState() {
        const fallback = {
          currentUser: null,
          employees: DEFAULT_EMPLOYEES.slice(),
          messages: {},
          soundEnabled: true
        };
        try {
          const raw = localStorage.getItem(STORAGE_KEY);
          if (!raw) return fallback;
          const parsed = JSON.parse(raw);
          return {
            currentUser: parsed.currentUser || null,
            employees: Array.isArray(parsed.employees) && parsed.employees.length ? parsed.employees : fallback.employees,
            messages: parsed.messages && typeof parsed.messages === "object" ? parsed.messages : {},
            soundEnabled: parsed.soundEnabled !== false
          };
        } catch (e) {
          return fallback;
        }
      }

      function syncToCloud() {
        if (!cloudDocRef || !cloudSetDoc || isApplyingCloudUpdate) return;
        cloudSetDoc(cloudDocRef, {
          employees: memoryStore.employees,
          messages: memoryStore.messages,
          updatedAt: Date.now()
        }, { merge: true }).catch(() => {});
      }

      function saveState(broadcast = true) {
        try {
          localStorage.setItem(STORAGE_KEY, JSON.stringify(memoryStore));
        } catch (e) {
          showToast("تنبيه: مساحة التخزين المحلية ممتلئة أو مقيدة");
        }
        if (broadcast && bc) {
          bc.postMessage({ type: "STATE_UPDATE", state: memoryStore });
        }
        syncToCloud();
      }

      function applyIncomingRemoteData(remoteEmployees, remoteMessages) {
        const prevCount = getTotalMessageCount(memoryStore.messages);
        const nextCount = getTotalMessageCount(remoteMessages);

        isApplyingCloudUpdate = true;
        if (Array.isArray(remoteEmployees) && remoteEmployees.length) {
          memoryStore.employees = remoteEmployees;
        }
        if (remoteMessages && typeof remoteMessages === "object") {
          memoryStore.messages = remoteMessages;
        }
        try {
          localStorage.setItem(STORAGE_KEY, JSON.stringify(memoryStore));
        } catch (e) {}
        isApplyingCloudUpdate = false;

        if (currentUser) {
          renderLists();
          if (activeChat) {
            renderMessages(activeChat.id);
          }
          if (nextCount > prevCount) {
            playNotificationChime("incoming");
            vibrateDevice();
            showToast("وصلت رسالة جديدة");
          }
        }
      }

      if (bc) {
        bc.onmessage = (event) => {
          const data = event.data;
          if (!data || data.type !== "STATE_UPDATE" || !data.state) return;
          applyIncomingRemoteData(data.state.employees, data.state.messages);
        };
      }

      window.addEventListener("storage", (e) => {
        if (e.key === STORAGE_KEY && e.newValue) {
          try {
            const parsed = JSON.parse(e.newValue);
            applyIncomingRemoteData(parsed.employees, parsed.messages);
          } catch (err) {}
        }
      });

      async function initFirebaseCloud() {
        if (!hasFirebaseConfig()) {
          cloudStatusText.textContent = "الوضع المحلي مفعل حالياً. أضف بيانات Firebase في أعلى وسم <script> لتفعيل المزامنة السحابية بين الأجهزة.";
          return;
        }
        try {
          const [{ initializeApp }, { getFirestore, doc, setDoc, onSnapshot }] = await Promise.all([
            import("https://www.gstatic.com/firebasejs/10.12.2/firebase-app.js"),
            import("https://www.gstatic.com/firebasejs/10.12.2/firebase-firestore.js")
          ]);
          const app = initializeApp(FIREBASE_CONFIG);
          const db = getFirestore(app);
          cloudDocRef = doc(db, FIRESTORE_COLLECTION, FIRESTORE_DOC_ID);
          cloudSetDoc = setDoc;
          cloudStatusText.textContent = `متصل بقاعدة البيانات السحابية (${FIREBASE_CONFIG.projectId}) والمزامنة الحية مفعلة.`;

          onSnapshot(cloudDocRef, (snap) => {
            if (!snap.exists()) return;
            const data = snap.data();
            applyIncomingRemoteData(data.employees, data.messages);
          });
        } catch (e) {
          cloudStatusText.textContent = "تعذر الاتصال بقاعدة البيانات السحابية حالياً؛ يتم العمل محلياً حتى التحقق من الإعدادات.";
        }
      }

      function getTotalMessageCount(msgsObj) {
        if (!msgsObj) return 0;
        return Object.values(msgsObj).reduce((sum, arr) => sum + (Array.isArray(arr) ? arr.length : 0), 0);
      }

      // تفعيل الصوت والتنبيهات
      function unlockAudio() {
        try {
          if (!audioCtx) {
            const AudioContextClass = window.AudioContext || window.webkitAudioContext;
            if (AudioContextClass) audioCtx = new AudioContextClass();
          }
          if (audioCtx && audioCtx.state === "suspended") {
            audioCtx.resume();
          }
        } catch (e) {}
      }

      function playNotificationChime(mode = "incoming") {
        if (!soundEnabled) return;
        unlockAudio();
        try {
          if (!audioCtx) return;
          const now = audioCtx.currentTime;
          const notes = mode === "outgoing" ? [660] : [784, 1046.5];

          notes.forEach((freq, idx) => {
            const osc = audioCtx.createOscillator();
            const gain = audioCtx.createGain();
            osc.type = "sine";
            const startAt = now + idx * 0.14;
            osc.frequency.setValueAtTime(freq, startAt);

            gain.gain.setValueAtTime(0.001, startAt);
            gain.gain.exponentialRampToValueAtTime(0.18, startAt + 0.02);
            gain.gain.exponentialRampToValueAtTime(0.0001, startAt + 0.24);

            osc.connect(gain);
            gain.connect(audioCtx.destination);
            osc.start(startAt);
            osc.stop(startAt + 0.25);
          });
        } catch (e) {}
      }

      function vibrateDevice() {
        if (navigator.vibrate) {
          try {
            navigator.vibrate([120, 60, 120]);
          } catch (e) {}
        }
      }

      function updateSoundButton() {
        soundToggleBtn.textContent = soundEnabled ? "🔊 صوت" : "🔇 صامت";
      }

      soundToggleBtn.addEventListener("click", () => {
        unlockAudio();
        soundEnabled = !soundEnabled;
        memoryStore.soundEnabled = soundEnabled;
        updateSoundButton();
        saveState(false);
        showToast(soundEnabled ? "تم تفعيل صوت التنبيهات" : "تم كتم صوت التنبيهات");
      });

      testSoundBtn.addEventListener("click", () => {
        soundEnabled = true;
        memoryStore.soundEnabled = true;
        updateSoundButton();
        playNotificationChime("incoming");
        vibrateDevice();
        showToast("اختبار نغمة الإشعار");
      });

      // التنقل بين الشاشات
      function showScreen(screenEl) {
        [loginScreen, mainScreen, chatScreen].forEach((el) => el.classList.remove("active"));
        screenEl.classList.add("active");
      }

      // تسجيل الدخول
      loginForm.addEventListener("submit", (e) => {
        e.preventDefault();
        unlockAudio();

        const name = empNameInput.value.trim();
        const phone = empPhoneInput.value.trim();
        const dept = empDeptInput.value;
        const code = companyCodeInput.value.trim();

        if (!name || !phone) {
          loginError.textContent = "يرجى إدخال الاسم الكامل ورقم الهاتف.";
          loginError.style.display = "block";
          return;
        }

        if (code !== SECRET_CODE) {
          loginError.textContent = "رمز الشركة غير صحيح. يرجى التحقق من الرمز المصرح به.";
          loginError.style.display = "block";
          return;
        }

        loginError.style.display = "none";
        currentUser = { name, phone, dept, online: true };
        memoryStore.currentUser = currentUser;

        const existingIdx = memoryStore.employees.findIndex((emp) => emp.phone === phone);
        if (existingIdx >= 0) {
          memoryStore.employees[existingIdx] = { ...memoryStore.employees[existingIdx], name, dept, online: true };
        } else {
          memoryStore.employees.push({ name, phone, dept, online: true });
        }

        saveState(true);
        enterMainApp();
      });

      function enterMainApp() {
        updateSoundButton();
        currentUserInfo.textContent = `${currentUser.name} (${currentUser.dept})`;
        renderLists();
        showScreen(mainScreen);
      }

      logoutBtn.addEventListener("click", () => {
        if (currentUser) {
          const emp = memoryStore.employees.find((x) => x.phone === currentUser.phone);
          if (emp) emp.online = false;
        }
        currentUser = null;
        memoryStore.currentUser = null;
        activeChat = null;
        companyCodeInput.value = "";
        saveState(true);
        showScreen(loginScreen);
      });

      // التبويبات
      document.querySelectorAll(".tab-btn").forEach((btn) => {
        btn.addEventListener("click", () => {
          document.querySelectorAll(".tab-btn").forEach((b) => b.classList.remove("active"));
          btn.classList.add("active");
          const targetId = btn.getAttribute("data-tab");
          ["chatsTab", "onlineTab", "toolsTab"].forEach((id) => {
            document.getElementById(id).style.display = (id === targetId) ? "block" : "none";
          });
          mainSearchWrap.style.display = (targetId === "toolsTab") ? "none" : "block";
        });
      });

      mainSearchInput.addEventListener("input", () => {
        renderLists();
      });

      chatSearchInput.addEventListener("input", () => {
        if (activeChat) {
          renderMessages(activeChat.id);
        }
      });

      function getDmChatId(phoneA, phoneB) {
        const pair = [String(phoneA), String(phoneB)].sort();
        return `dm_${pair[0]}_${pair[1]}`;
      }

      function getLastMessageText(chatId) {
        const list = memoryStore.messages[chatId] || [];
        if (!list.length) return "لا توجد رسائل بعد";
        const last = list[list.length - 1];
        if (last.type === "image") return "📷 صورة";
        if (last.type === "file") return `📎 ملف: ${last.fileName || "مرفق"}`;
        return `${last.senderName}: ${last.text}`;
      }

      function chatMatchesQuery(chatId, q) {
        if (!q) return true;
        const list = memoryStore.messages[chatId] || [];
        return list.some((m) =>
          String(m.text || "").toLowerCase().includes(q) ||
          String(m.senderName || "").toLowerCase().includes(q) ||
          String(m.fileName || "").toLowerCase().includes(q)
        );
      }

      function renderLists() {
        if (!currentUser) return;
        const q = (mainSearchInput.value || "").trim().toLowerCase();

        // مجموعات الأقسام
        deptList.innerHTML = "";
        const filteredDepts = DEPARTMENTS.filter((dept) => {
          if (!q) return true;
          return (
            dept.name.toLowerCase().includes(q) ||
            dept.desc.toLowerCase().includes(q) ||
            chatMatchesQuery(dept.id, q)
          );
        });

        if (!filteredDepts.length) {
          deptList.innerHTML = `<div class="info-card">لا توجد أقسام مطابقة للبحث.</div>`;
        } else {
          filteredDepts.forEach((dept) => {
            const item = document.createElement("div");
            item.className = "chat-item";
            item.innerHTML = `
              <div class="chat-meta">
                <div class="chat-name"># ${escapeHtml(dept.name)}</div>
                <div class="chat-sub">${escapeHtml(getLastMessageText(dept.id))}</div>
              </div>
              <span class="badge-count">قسم</span>
            `;
            item.addEventListener("click", () => {
              openChat({
                id: dept.id,
                title: dept.name,
                subtitle: dept.desc
              });
            });
            deptList.appendChild(item);
          });
        }

        // المحادثات الفردية وقائمة المتصلين
        const others = memoryStore.employees.filter((emp) => emp.phone !== currentUser.phone);
        const onlineEmployees = memoryStore.employees.filter((emp) => emp.online);
        onlineCount.textContent = String(onlineEmployees.length);

        const filteredOthers = others.filter((emp) => {
          if (!q) return true;
          const chatId = getDmChatId(currentUser.phone, emp.phone);
          return (
            emp.name.toLowerCase().includes(q) ||
            emp.dept.toLowerCase().includes(q) ||
            emp.phone.toLowerCase().includes(q) ||
            chatMatchesQuery(chatId, q)
          );
        });

        dmList.innerHTML = "";
        if (!filteredOthers.length) {
          dmList.innerHTML = `<div class="info-card">${q ? "لا توجد محادثات مطابقة للبحث." : "لا يوجد موظفون آخرون مسجلون حالياً."}</div>`;
        } else {
          filteredOthers.forEach((emp) => {
            const chatId = getDmChatId(currentUser.phone, emp.phone);
            const item = document.createElement("div");
            item.className = "chat-item";
            item.innerHTML = `
              <div class="chat-meta">
                <div class="chat-name">
                  <span class="status-dot" style="background:${emp.online ? "#16a34a" : "#94a3b8"}"></span>
                  ${escapeHtml(emp.name)} (${escapeHtml(emp.dept)})
                </div>
                <div class="chat-sub">${escapeHtml(getLastMessageText(chatId))}</div>
              </div>
              <span style="font-size:11px;color:var(--muted);">${emp.online ? "متصل" : "غير متصل"}</span>
            `;
            item.addEventListener("click", () => {
              openChat({
                id: chatId,
                title: emp.name,
                subtitle: `${emp.dept} • ${emp.phone}`
              });
            });
            dmList.appendChild(item);
          });
        }

        const filteredOnline = onlineEmployees.filter((emp) => {
          if (!q) return true;
          return (
            emp.name.toLowerCase().includes(q) ||
            emp.dept.toLowerCase().includes(q) ||
            emp.phone.toLowerCase().includes(q)
          );
        });

        onlineList.innerHTML = "";
        if (!filteredOnline.length) {
          onlineList.innerHTML = `<div class="info-card">لا يوجد موظفون متصلون مطابقون للبحث.</div>`;
        } else {
          filteredOnline.forEach((emp) => {
            const isMe = emp.phone === currentUser.phone;
            const row = document.createElement("div");
            row.className = "chat-item";
            row.innerHTML = `
              <div class="chat-meta">
                <div class="chat-name">
                  <span class="status-dot"></span>
                  ${escapeHtml(emp.name)} ${isMe ? "(أنت)" : ""}
                </div>
                <div class="chat-sub">${escapeHtml(emp.dept)} • ${escapeHtml(emp.phone)}</div>
              </div>
              <span style="font-size:12px;color:var(--success);font-weight:700;">متصل الآن</span>
            `;
            if (!isMe) {
              row.addEventListener("click", () => {
                openChat({
                  id: getDmChatId(currentUser.phone, emp.phone),
                  title: emp.name,
                  subtitle: `${emp.dept} • ${emp.phone}`
                });
              });
            }
            onlineList.appendChild(row);
          });
        }
      }

      function openChat(chatObj) {
        unlockAudio();
        activeChat = chatObj;
        activeChatTitle.textContent = chatObj.title;
        activeChatSub.textContent = chatObj.subtitle;
        chatSearchInput.value = "";
        renderMessages(chatObj.id);
        showScreen(chatScreen);
        msgInput.focus();
      }

      backToMainBtn.addEventListener("click", () => {
        activeChat = null;
        chatSearchInput.value = "";
        renderLists();
        showScreen(mainScreen);
      });

      function renderMessages(chatId) {
        const allMsgs = memoryStore.messages[chatId] || [];
        const q = (chatSearchInput.value || "").trim().toLowerCase();
        const msgs = q
          ? allMsgs.filter((m) =>
              String(m.text || "").toLowerCase().includes(q) ||
              String(m.senderName || "").toLowerCase().includes(q) ||
              String(m.fileName || "").toLowerCase().includes(q)
            )
          : allMsgs;

        messagesArea.innerHTML = "";

        if (!msgs.length) {
          messagesArea.innerHTML = `<div style="text-align:center;color:var(--muted);font-size:13px;margin-top:24px;">${
            q ? "لا توجد رسائل مطابقة لبحثك في هذه المحادثة." : "ابدأ المراسلة الآن، تُحفظ الرسائل تلقائياً."
          }</div>`;
          return;
        }

        msgs.forEach((m) => {
          const isMine = currentUser && m.senderPhone === currentUser.phone;
          const bubble = document.createElement("div");
          bubble.className = `msg-bubble ${isMine ? "msg-out" : "msg-in"}`;

          let bodyHtml = "";
          if (m.text) {
            bodyHtml += `<div>${escapeHtml(m.text)}</div>`;
          }
          if (m.type === "image" && m.fileData) {
            bodyHtml += `<img class="msg-img" src="${m.fileData}" alt="${escapeHtml(m.fileName || "صورة")}" />`;
          } else if (m.type === "file" && m.fileData) {
            bodyHtml += `
              <div class="file-card">
                <div>📎 ${escapeHtml(m.fileName || "ملف مرفق")} (${formatSize(m.fileSize || 0)})</div>
                <a href="${m.fileData}" download="${escapeHtml(m.fileName || "attachment")}">تنزيل الملف</a>
              </div>
            `;
          }

          bubble.innerHTML = `
            <div class="msg-sender">${escapeHtml(m.senderName)} • ${escapeHtml(m.senderDept || "")}</div>
            ${bodyHtml}
            <div class="msg-time">${escapeHtml(m.timeLabel || "")}</div>
          `;
          messagesArea.appendChild(bubble);
        });

        messagesArea.scrollTop = messagesArea.scrollHeight;
      }

      function appendMessageToChat(chatId, payload) {
        if (!memoryStore.messages[chatId]) {
          memoryStore.messages[chatId] = [];
        }
        const now = new Date();
        const timeLabel = now.toLocaleTimeString("ar", { hour: "2-digit", minute: "2-digit" });

        memoryStore.messages[chatId].push({
          id: `${Date.now()}_${Math.random().toString(36).slice(2, 7)}`,
          senderName: currentUser.name,
          senderPhone: currentUser.phone,
          senderDept: currentUser.dept,
          timeLabel,
          ...payload
        });

        saveState(true);
        renderMessages(chatId);
        renderLists();
        playNotificationChime("outgoing");
      }

      composerForm.addEventListener("submit", (e) => {
        e.preventDefault();
        if (!activeChat || !currentUser) return;
        const text = msgInput.value.trim();
        if (!text) return;

        appendMessageToChat(activeChat.id, {
          type: "text",
          text
        });
        msgInput.value = "";
      });

      attachFileBtn.addEventListener("click", () => {
        fileInput.click();
      });

      fileInput.addEventListener("change", () => {
        const file = fileInput.files && fileInput.files[0];
        if (!file || !activeChat || !currentUser) return;

        if (file.size > 2 * 1024 * 1024) {
          showToast("حجم الملف أكبر من 2 ميجابايت للتخزين المحلي");
          fileInput.value = "";
          return;
        }

        const reader = new FileReader();
        reader.onload = () => {
          const isImage = file.type.startsWith("image/");
          appendMessageToChat(activeChat.id, {
            type: isImage ? "image" : "file",
            text: msgInput.value.trim() || "",
            fileName: file.name,
            fileSize: file.size,
            fileData: reader.result
          });
          msgInput.value = "";
          fileInput.value = "";
          showToast("تم إرسال المرفق وحفظه");
        };
        reader.readAsDataURL(file);
      });

      // تصدير واستيراد نسخة احتياطية
      exportBtn.addEventListener("click", () => {
        const dataStr = JSON.stringify({
          exportedAt: new Date().toISOString(),
          employees: memoryStore.employees,
          messages: memoryStore.messages
        }, null, 2);

        const blob = new Blob([dataStr], { type: "application/json" });
        const url = URL.createObjectURL(blob);
        const a = document.createElement("a");
        a.href = url;
        a.download = "company-messenger-backup.json";
        a.click();
        URL.revokeObjectURL(url);
        showToast("تم تصدير النسخة الاحتياطية");
      });

      importTriggerBtn.addEventListener("click", () => {
        importFileInput.click();
      });

      importFileInput.addEventListener("change", () => {
        const file = importFileInput.files && importFileInput.files[0];
        if (!file) return;
        const reader = new FileReader();
        reader.onload = () => {
          try {
            const parsed = JSON.parse(reader.result);
            if (parsed.messages && typeof parsed.messages === "object") {
              memoryStore.messages = parsed.messages;
            }
            if (Array.isArray(parsed.employees)) {
              memoryStore.employees = parsed.employees;
            }
            saveState(true);
            renderLists();
            if (activeChat) renderMessages(activeChat.id);
            showToast("تم استيراد النسخة الاحتياطية بنجاح");
          } catch (err) {
            showToast("ملف النسخة الاحتياطية غير صالح");
          }
          importFileInput.value = "";
        };
        reader.readAsText(file);
      });

      function escapeHtml(str) {
        return String(str || "")
          .replace(/&/g, "&amp;")
          .replace(/</g, "&lt;")
          .replace(/>/g, "&gt;")
          .replace(/"/g, "&quot;");
      }

      function formatSize(bytes) {
        if (bytes < 1024) return `${bytes} B`;
        if (bytes < 1024 * 1024) return `${(bytes / 1024).toFixed(1)} KB`;
        return `${(bytes / (1024 * 1024)).toFixed(1)} MB`;
      }

      initFirebaseCloud();

      if (currentUser) {
        enterMainApp();
      } else {
        showScreen(loginScreen);
      }
    })();
  </script>
</body>
</html>
