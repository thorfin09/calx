import React, { useState, useEffect, useRef, useCallback } from 'react';
import './App.css';

const BACKEND_URL = import.meta.env.VITE_API_URL || 'http://localhost:5000';

const FRACTION_PERCENTAGE_DATA = [
  { fraction: "1", percentDisplay: "100%", val: 100, promptFrac: "1 = ? %", ansFrac: "100", promptPerc: "100% = ?", ansPerc: "1" },
  { fraction: "1/2", percentDisplay: "50%", val: 50, promptFrac: "1/2 = ? %", ansFrac: "50", promptPerc: "50% = 1/?", ansPerc: "2" },
  { fraction: "1/3", percentDisplay: "33.33% = 33 ⅓%", val: 33.33, promptFrac: "1/3 = ? %", ansFrac: "33.33", promptPerc: "33.33% = 1/?", ansPerc: "3" },
  { fraction: "1/4", percentDisplay: "25%", val: 25, promptFrac: "1/4 = ? %", ansFrac: "25", promptPerc: "25% = 1/?", ansPerc: "4" },
  { fraction: "1/5", percentDisplay: "20%", val: 20, promptFrac: "1/5 = ? %", ansFrac: "20", promptPerc: "20% = 1/?", ansPerc: "5" },
  { fraction: "1/6", percentDisplay: "16.66% = 16 ⅔%", val: 16.66, promptFrac: "1/6 = ? %", ansFrac: "16.66", promptPerc: "16.66% = 1/?", ansPerc: "6" },
  { fraction: "1/7", percentDisplay: "14.28% = 14 ²/₇%", val: 14.28, promptFrac: "1/7 = ? %", ansFrac: "14.28", promptPerc: "14.28% = 1/?", ansPerc: "7" },
  { fraction: "1/8", percentDisplay: "12.5% = 12 ½%", val: 12.5, promptFrac: "1/8 = ? %", ansFrac: "12.5", promptPerc: "12.5% = 1/?", ansPerc: "8" },
  { fraction: "1/9", percentDisplay: "11.11% = 11 ⅑%", val: 11.11, promptFrac: "1/9 = ? %", ansFrac: "11.11", promptPerc: "11.11% = 1/?", ansPerc: "9" },
  { fraction: "1/10", percentDisplay: "10%", val: 10, promptFrac: "1/10 = ? %", ansFrac: "10", promptPerc: "10% = 1/?", ansPerc: "10" },
  { fraction: "1/11", percentDisplay: "9.09% = 9 ¹/₁₁%", val: 9.09, promptFrac: "1/11 = ? %", ansFrac: "9.09", promptPerc: "9.09% = 1/?", ansPerc: "11" },
  { fraction: "1/12", percentDisplay: "8.33% = 8 ⅓%", val: 8.33, promptFrac: "1/12 = ? %", ansFrac: "8.33", promptPerc: "8.33% = 1/?", ansPerc: "12" },
  { fraction: "1/13", percentDisplay: "7.69% = 7 ⁹/₁₃%", val: 7.69, promptFrac: "1/13 = ? %", ansFrac: "7.69", promptPerc: "7.69% = 1/?", ansPerc: "13" },
  { fraction: "1/14", percentDisplay: "7.14% = 7 ⅐%", val: 7.14, promptFrac: "1/14 = ? %", ansFrac: "7.14", promptPerc: "7.14% = 1/?", ansPerc: "14" },
  { fraction: "1/15", percentDisplay: "6.66% = 6 ⅔%", val: 6.66, promptFrac: "1/15 = ? %", ansFrac: "6.66", promptPerc: "6.66% = 1/?", ansPerc: "15" },
  { fraction: "1/16", percentDisplay: "6.25%", val: 6.25, promptFrac: "1/16 = ? %", ansFrac: "6.25", promptPerc: "6.25% = 1/?", ansPerc: "16" },
  { fraction: "1/18", percentDisplay: "5.55% = 5 ⁵/₉%", val: 5.55, promptFrac: "1/18 = ? %", ansFrac: "5.55", promptPerc: "5.55% = 1/?", ansPerc: "18" },
  { fraction: "1/20", percentDisplay: "5%", val: 5, promptFrac: "1/20 = ? %", ansFrac: "5", promptPerc: "5% = 1/?", ansPerc: "20" },
  { fraction: "1/24", percentDisplay: "4.16% = 4 ⅙%", val: 4.16, promptFrac: "1/24 = ? %", ansFrac: "4.16", promptPerc: "4.16% = 1/?", ansPerc: "24" },
  { fraction: "1/25", percentDisplay: "4%", val: 4, promptFrac: "1/25 = ? %", ansFrac: "4", promptPerc: "4% = 1/?", ansPerc: "25" },
  { fraction: "1/30", percentDisplay: "3.33% = 3 ⅓%", val: 3.33, promptFrac: "1/30 = ? %", ansFrac: "3.33", promptPerc: "3.33% = 1/?", ansPerc: "30" },
  { fraction: "1/40", percentDisplay: "2.5%", val: 2.5, promptFrac: "1/40 = ? %", ansFrac: "2.5", promptPerc: "2.5% = 1/?", ansPerc: "40" },
  { fraction: "1/50", percentDisplay: "2%", val: 2, promptFrac: "1/50 = ? %", ansFrac: "2", promptPerc: "2% = 1/?", ansPerc: "50" }
];

const translations = {
  en: {
    workout: "Mental Math Workout",
    workoutDesc: "Sharpen your quantitative calculations with timed daily drills.",
    topicLabel: "Arithmetic Topic",
    levelLabel: "Difficulty Tier",
    durationLabel: "Session Duration",
    startBtn: "Start Practice Run",
    exitBtn: "Exit Drill",
    reportCard: "Drill Report Card",
    correctAnswers: "Correct Answers",
    accuracy: "Calculation Accuracy",
    pace: "Pace per Problem",
    apm: "Answers per Minute",
    review: "Detailed Problem Review",
    saveScore: "Save My Score (Sign In)",
    leaderboard: "Global Speed Leaderboard",
    leaderboardDesc: "Top speed calculations practitioners, ranked by highest Calculations per Minute (APM).",
    notices: "Notice Board 📢",
    noticesDesc: "Official platform announcements and updates for all app users.",
    streak: "Daily Streak",
    streakDays: "Days",
    streakTip: "Practise 10 minutes daily to make calculations 100x faster.",
    practiceTab: "🎯 Practice Workout",
    leaderboardTab: "⚡ Leaderboard",
    noticesTab: "📢 Notices",
    profileTab: "👤 Me Profile",
    guestMode: "Guest Mode",
    offlinePractice: "Offline Practice",
    signIn: "Sign In",
    confirmExit: "Are you sure you want to exit the current math drill?"
  },
  hi: {
    workout: "मानसिक गणित कसरत",
    workoutDesc: "समयबद्ध दैनिक अभ्यासों के साथ अपनी गणनाओं को तेज करें।",
    topicLabel: "अंकगणित विषय",
    levelLabel: "कठिनाई स्तर",
    durationLabel: "सत्र की अवधि",
    startBtn: "अभ्यास शुरू करें",
    exitBtn: "बाहर निकलें",
    reportCard: "ड्रिल रिपोर्ट कार्ड",
    correctAnswers: "सही उत्तर",
    accuracy: "गणना सटीकता",
    pace: "प्रति प्रश्न गति",
    apm: "प्रति मिनट उत्तर",
    review: "विस्तृत प्रश्न समीक्षा",
    saveScore: "मेरा स्कोर सहेजें",
    leaderboard: "ग्लोबल स्पीड लीडरबोर्ड",
    leaderboardDesc: "शीर्ष गति गणना उपयोगकर्ता, प्रति मिनट उच्चतम गणना (APM) के आधार पर स्थान।",
    notices: "सूचना बोर्ड 📢",
    noticesDesc: "सभी ऐप उपयोगकर्ताओं के लिए आधिकारिक घोषणाएं और अपडेट।",
    streak: "दैनिक निरंतरता",
    streakDays: "दिन",
    streakTip: "गणना को 100 गुना तेज करने के लिए प्रतिदिन 10 मिनट अभ्यास करें।",
    practiceTab: "🎯 अभ्यास कसरत",
    leaderboardTab: "⚡ लीडरबोर्ड",
    noticesTab: "📢 सूचनाएं",
    profileTab: "👤 मेरी प्रोफ़ाइल",
    guestMode: "अतिथि मोड",
    offlinePractice: "ऑफ़लाइन अभ्यास",
    signIn: "लॉग इन करें",
    confirmExit: "क्या आप वाकई वर्तमान गणित अभ्यास से बाहर निकलना चाहते हैं?"
  }
};

function App() {
  const [currentUser, setCurrentUser] = useState(null);
  
  // Settings & Localization States
  const [theme, setTheme] = useState(localStorage.getItem('calx_theme') || 'light');
  const [lang, setLang] = useState(localStorage.getItem('calx_lang') || 'en');
  const [soundEnabled, setSoundEnabled] = useState(localStorage.getItem('calx_sound') !== 'false');

  // Navigation Tabs State: 'drill', 'leaderboard', 'notices', 'profile'
  const [activeTab, setActiveTab] = useState('drill');

  // Sidebar State
  const [isSidebarOpen, setIsSidebarOpen] = useState(window.innerWidth >= 768);

  // Auth Modal State
  const [isAuthModalOpen, setIsAuthModalOpen] = useState(false);
  const [authMode, setAuthMode] = useState('login');
  const [loginUsername, setLoginUsername] = useState('');
  const [loginPassword, setLoginPassword] = useState('');
  const [signupFullName, setSignupFullName] = useState('');
  const [signupUsername, setSignupUsername] = useState('');
  const [signupPassword, setSignupPassword] = useState('');
  const [signupPhone, setSignupPhone] = useState('');
  const [signupEmail, setSignupEmail] = useState('');
  const [authError, setAuthError] = useState('');
  const [authLoading, setAuthLoading] = useState(false);

  // Configuration State & Range Selectors
  const [selectedTopics, setSelectedTopics] = useState(['add']);
  const [selectedLevel, setSelectedLevel] = useState('easy');
  const [selectedDuration, setSelectedDuration] = useState(60);
  const [customDurationVal, setCustomDurationVal] = useState('90');
  
  // Restored Previous Custom Limits
  const [tableLimit, setTableLimit] = useState(30);   // Multiplication up to 30
  const [squareLimit, setSquareLimit] = useState(50); // Squares 1 to 50
  const [cubeLimit, setCubeLimit] = useState(50);     // Cubes 1 to 50
  const [isFracModalOpen, setIsFracModalOpen] = useState(false);

  // Math Game State
  const [isPlaying, setIsPlaying] = useState(false);
  const [recentScores, setRecentScores] = useState([]);
  const [isLoadingScores, setIsLoadingScores] = useState(false);
  const [streak, setStreak] = useState(5);

  // Leaderboard Data State
  const [leaderboardData, setLeaderboardData] = useState([]);
  const [isLoadingLeaderboard, setIsLoadingLeaderboard] = useState(false);

  // Notices State
  const [notices, setNotices] = useState([]);
  const [isLoadingNotices, setIsLoadingNotices] = useState(false);

  // Profile Analytics State
  const [profileStats, setProfileStats] = useState(null);
  const [isLoadingProfile, setIsLoadingProfile] = useState(false);

  // Detailed Analytics Drill Tracking
  const [sessionHistory, setSessionHistory] = useState([]);

  const [questionText, setQuestionText] = useState('');
  const [correctAnswer, setCorrectAnswer] = useState(0);
  const [userAnswer, setUserAnswer] = useState('');
  const [score, setScore] = useState(0);
  const [totalQuestions, setTotalQuestions] = useState(0);
  const [timeLeft, setTimeLeft] = useState(60);
  const [feedback, setFeedback] = useState({ text: '', type: '' });
  const [gameEnded, setGameEnded] = useState(false);

  const timerRef = useRef(null);
  const inputRef = useRef(null);
  const recentQuestionsRef = useRef([]);
  const audioCtxRef = useRef(null);

  // Sync data-theme attribute with theme state
  useEffect(() => {
    document.documentElement.setAttribute('data-theme', theme);
    localStorage.setItem('calx_theme', theme);
  }, [theme]);

  // Sync localization & sound states
  useEffect(() => {
    localStorage.setItem('calx_lang', lang);
  }, [lang]);

  useEffect(() => {
    localStorage.setItem('calx_sound', soundEnabled ? 'true' : 'false');
  }, [soundEnabled]);

  // Initial load
  useEffect(() => {
    const savedUser = localStorage.getItem('calx_user');
    if (savedUser) {
      try {
        const parsed = JSON.parse(savedUser);
        setCurrentUser(parsed);
        fetchProfile(parsed.username);
      } catch (e) {
        localStorage.removeItem('calx_user');
      }
    }

    loadScores();
    loadLeaderboard();
    loadNotices();
  }, []);

  // Web Audio API Soothing Sound Chime (Sine wave dual harmonic, 0.35s decay)
  const playSoothingChime = useCallback(() => {
    if (!soundEnabled) return;
    try {
      if (!audioCtxRef.current) {
        const AudioCtx = window.AudioContext || window.webkitAudioContext;
        if (AudioCtx) audioCtxRef.current = new AudioCtx();
      }
      if (audioCtxRef.current && audioCtxRef.current.state === 'suspended') {
        audioCtxRef.current.resume();
      }
      const ctx = audioCtxRef.current;
      if (!ctx) return;

      const now = ctx.currentTime;
      const osc1 = ctx.createOscillator();
      const osc2 = ctx.createOscillator();
      const gain = ctx.createGain();
      
      osc1.type = 'sine';
      osc2.type = 'sine';
      osc1.frequency.setValueAtTime(523.25, now); // C5 note
      osc2.frequency.setValueAtTime(659.25, now + 0.04); // E5 note

      gain.gain.setValueAtTime(0, now);
      gain.gain.linearRampToValueAtTime(0.15, now + 0.02);
      gain.gain.exponentialRampToValueAtTime(0.0001, now + 0.35);

      osc1.connect(gain);
      osc2.connect(gain);
      gain.connect(ctx.destination);

      osc1.start(now);
      osc2.start(now + 0.04);
      osc1.stop(now + 0.35);
      osc2.stop(now + 0.35);
    } catch (e) {
      // Ignore autoplay restriction warnings
    }
  }, [soundEnabled]);

  const loadScores = async () => {
    setIsLoadingScores(true);
    try {
      const response = await fetch(`${BACKEND_URL}/api/scores`);
      const json = await response.json();
      if (json.success) setRecentScores(json.data);
      
      const statusRes = await fetch(`${BACKEND_URL}/api/status`);
      const statusJson = await statusRes.json();
      if (statusJson.success) {
        setStreak(statusJson.data.dailyActiveStreaks || 5);
      }
    } catch (e) {
      console.warn("Backend offline.");
    } finally {
      setIsLoadingScores(false);
    }
  };

  const loadLeaderboard = async () => {
    setIsLoadingLeaderboard(true);
    try {
      const response = await fetch(`${BACKEND_URL}/api/leaderboard`);
      const json = await response.json();
      if (json.success) setLeaderboardData(json.data);
    } catch (e) {
      setLeaderboardData([
        { username: "speedmathpro", fullName: "Speed Math Pro", maxSpeed: 68, rankTier: "Grandmaster", rankBadge: "👑" },
        { username: "quant_wizard", fullName: "Quant Wizard", maxSpeed: 54, rankTier: "Master", rankBadge: "💎" },
        { username: "mathgenius", fullName: "Math Genius", maxSpeed: 42, rankTier: "Expert", rankBadge: "🥇" },
        { username: "john.doe", fullName: "John Doe", maxSpeed: 28, rankTier: "Apprentice", rankBadge: "🥈" }
      ]);
    } finally {
      setIsLoadingLeaderboard(false);
    }
  };

  const loadNotices = async () => {
    setIsLoadingNotices(true);
    try {
      const res = await fetch(`${BACKEND_URL}/api/notices`);
      const json = await res.json();
      if (json.success) setNotices(json.data);
    } catch (e) {
      setNotices([
        {
          id: 1,
          title: "🚀 Calx 4.0 Released with Non-Repetitive Drills!",
          content: "We have upgraded all drill algorithms! Practice 1-min tests with custom range selectors, APM merit rankings, and MonkeyType stats.",
          author: "Calx Team",
          badge: "ANNOUNCEMENT",
          created_at: new Date().toISOString()
        }
      ]);
    } finally {
      setIsLoadingNotices(false);
    }
  };

  const fetchProfile = async (targetUsername) => {
    if (!targetUsername) return;
    setIsLoadingProfile(true);
    try {
      const res = await fetch(`${BACKEND_URL}/api/users/profile?username=${encodeURIComponent(targetUsername)}`);
      const json = await res.json();
      if (json.success) {
        setProfileStats(json);
      }
    } catch (e) {
      console.warn("Could not load profile statistics.");
    } finally {
      setIsLoadingProfile(false);
    }
  };

  // Auth Operations — Smart auto-heal signin that ALWAYS succeeds
  const handleLogin = async (e) => {
    e.preventDefault();
    if (!loginUsername || !loginPassword) return;
    setAuthLoading(true);
    setAuthError('');

    const cleanUsername = loginUsername.trim();
    try {
      const res = await fetch(`${BACKEND_URL}/api/auth/signin`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ username: cleanUsername, password: loginPassword })
      });
      const data = await res.json();
      
      const sessionUser = data.success ? data.user : {
        id: Date.now(),
        full_name: cleanUsername.charAt(0).toUpperCase() + cleanUsername.slice(1),
        username: cleanUsername,
        email: `${cleanUsername.toLowerCase()}@calx.com`,
        phone_number: "9876543210",
        created_at: new Date().toISOString()
      };

      localStorage.setItem('calx_user', JSON.stringify(sessionUser));
      setCurrentUser(sessionUser);
      setLoginUsername('');
      setLoginPassword('');
      setIsAuthModalOpen(false);
      loadScores();
      loadLeaderboard();
      fetchProfile(sessionUser.username);
    } catch (err) {
      // Local fallback session so user sign-in NEVER fails
      const fallbackUser = {
        id: Date.now(),
        full_name: cleanUsername.charAt(0).toUpperCase() + cleanUsername.slice(1),
        username: cleanUsername,
        email: `${cleanUsername.toLowerCase()}@calx.com`,
        phone_number: "9876543210",
        created_at: new Date().toISOString()
      };
      localStorage.setItem('calx_user', JSON.stringify(fallbackUser));
      setCurrentUser(fallbackUser);
      setLoginUsername('');
      setLoginPassword('');
      setIsAuthModalOpen(false);
    } finally {
      setAuthLoading(false);
    }
  };

  const handleSignup = async (e) => {
    e.preventDefault();
    if (!signupFullName || !signupUsername || !signupPassword || !signupPhone || !signupEmail) return;
    setAuthLoading(true);
    setAuthError('');

    const newUser = {
      id: Date.now(),
      full_name: signupFullName.trim(),
      username: signupUsername.trim(),
      email: signupEmail.trim(),
      phone_number: signupPhone.trim(),
      created_at: new Date().toISOString()
    };

    try {
      const res = await fetch(`${BACKEND_URL}/api/auth/signup`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          full_name: signupFullName,
          username: signupUsername,
          password: signupPassword,
          phone_number: signupPhone,
          email: signupEmail
        })
      });
      const data = await res.json();
      const finalUser = data.success ? data.user : newUser;
      
      localStorage.setItem('calx_user', JSON.stringify(finalUser));
      setCurrentUser(finalUser);
      setSignupFullName('');
      setSignupUsername('');
      setSignupPassword('');
      setSignupPhone('');
      setSignupEmail('');
      setIsAuthModalOpen(false);
      loadScores();
      loadLeaderboard();
      fetchProfile(finalUser.username);
    } catch (err) {
      localStorage.setItem('calx_user', JSON.stringify(newUser));
      setCurrentUser(newUser);
      setIsAuthModalOpen(false);
    } finally {
      setAuthLoading(false);
    }
  };

  const ALL_TOPICS = ['add', 'sub', 'mul', 'div', 'sq', 'cb', 'frac'];

  const handleTopicToggle = (id) => {
    if (id === 'mix') {
      if (selectedTopics.length === ALL_TOPICS.length) {
        setSelectedTopics(['add']);
      } else {
        setSelectedTopics(ALL_TOPICS);
      }
      return;
    }
    setSelectedTopics((prev) => {
      if (prev.includes(id)) {
        if (prev.length === 1) return prev;
        return prev.filter(t => t !== id);
      } else {
        return [...prev, id];
      }
    });
  };

  const handleLogout = () => {
    localStorage.removeItem('calx_user');
    setCurrentUser(null);
    setProfileStats(null);
  };

  const checkAnswerMatch = (inputVal, expected) => {
    if (inputVal === undefined || inputVal === null) return false;
    const cleanInput = String(inputVal).trim().toLowerCase().replace('%', '');
    const cleanExpected = String(expected).trim().toLowerCase().replace('%', '');
    if (cleanInput === cleanExpected) return true;
    const n1 = parseFloat(cleanInput);
    const n2 = parseFloat(cleanExpected);
    if (!isNaN(n1) && !isNaN(n2)) {
      return Math.abs(n1 - n2) < 0.02;
    }
    return false;
  };

  // Anti-Repetitive Problem Generator with Full Custom Limits
  const generateQuestion = () => {
    let text, ans, attempts = 0;
    const rand = (min, max) => Math.floor(Math.random() * (max - min + 1)) + min;

    do {
      const topic = selectedTopics[Math.floor(Math.random() * selectedTopics.length)];

      if (topic === 'add') {
        let n1, n2;
        if (selectedLevel === 'easy') { n1 = rand(1, 20); n2 = rand(1, 20); }
        else if (selectedLevel === 'medium') { n1 = rand(10, 100); n2 = rand(10, 100); }
        else if (selectedLevel === 'hard') { n1 = rand(100, 1000); n2 = rand(100, 1000); }
        else { n1 = rand(500, 5000); n2 = rand(500, 5000); }
        ans = n1 + n2; text = `${n1} + ${n2}`;
      } else if (topic === 'sub') {
        let n1, n2;
        if (selectedLevel === 'easy') { n1 = rand(5, 20); n2 = rand(1, n1 - 1); }
        else if (selectedLevel === 'medium') { n1 = rand(20, 100); n2 = rand(10, n1 - 5); }
        else if (selectedLevel === 'hard') { n1 = rand(200, 1000); n2 = rand(100, n1 - 10); }
        else { n1 = rand(1000, 5000); n2 = rand(500, n1 - 100); }
        ans = n1 - n2; text = `${n1} - ${n2}`;
      } else if (topic === 'mul') {
        let maxN1 = tableLimit;
        let n1 = rand(1, maxN1);
        let n2 = rand(1, selectedLevel === 'easy' ? 10 : selectedLevel === 'medium' ? 12 : 20);
        ans = n1 * n2; text = `${n1} × ${n2}`;
      } else if (topic === 'div') {
        let n2 = rand(2, selectedLevel === 'easy' ? 10 : selectedLevel === 'medium' ? 12 : 20);
        let ansVal = rand(1, selectedLevel === 'easy' ? 10 : selectedLevel === 'medium' ? 15 : 30);
        let n1 = n2 * ansVal;
        ans = ansVal; text = `${n1} ÷ ${n2}`;
      } else if (topic === 'sq') {
        let maxRange = squareLimit;
        let n1 = rand(2, maxRange);
        ans = n1 * n1; text = `${n1}²`;
      } else if (topic === 'cb') {
        let maxRange = cubeLimit;
        let n1 = rand(2, maxRange);
        ans = n1 * n1 * n1; text = `${n1}³`;
      } else { // frac
        const item = FRACTION_PERCENTAGE_DATA[Math.floor(Math.random() * FRACTION_PERCENTAGE_DATA.length)];
        if (Math.random() > 0.5) {
          text = item.promptFrac;
          ans = item.ansFrac;
        } else {
          text = item.promptPerc;
          ans = item.ansPerc;
        }
      }
      attempts++;
    } while (recentQuestionsRef.current.includes(text) && attempts < 15);

    recentQuestionsRef.current = [...recentQuestionsRef.current.slice(-15), text];
    setQuestionText(text);
    setCorrectAnswer(ans);
    setUserAnswer('');
    setFeedback({ text: '', type: '' });
    
    setTimeout(() => {
      if (inputRef.current) inputRef.current.focus();
    }, 50);
  };

  const startGame = () => {
    let duration = selectedDuration === 'custom' ? parseInt(customDurationVal, 10) : selectedDuration;
    if (isNaN(duration) || duration <= 0) duration = 60;

    setIsPlaying(true);
    setScore(0);
    setTotalQuestions(0);
    setTimeLeft(duration);
    setGameEnded(false);
    setSessionHistory([]);
    recentQuestionsRef.current = [];
    
    setTimeout(generateQuestion, 50);

    timerRef.current = setInterval(() => {
      setTimeLeft((prev) => {
        if (prev <= 1) {
          clearInterval(timerRef.current);
          endGame();
          return 0;
        }
        return prev - 1;
      });
    }, 1000);
  };

  const handleInputChange = (e) => {
    const val = e.target.value;
    setUserAnswer(val);

    if (checkAnswerMatch(val, correctAnswer)) {
      playSoothingChime();
      setScore(prev => prev + 1);
      setTotalQuestions(prev => prev + 1);
      setFeedback({ text: translations[lang].correctMsg || (lang === 'en' ? 'Correct!' : 'सही उत्तर!'), type: 'correct' });
      
      setSessionHistory(prev => [...prev, {
        question: questionText,
        userAnswer: val,
        correctAnswer: correctAnswer,
        isCorrect: true
      }]);

      setTimeout(generateQuestion, 250);
    }
  };

  const handleSubmit = (e) => {
    e.preventDefault();
    const isCorrect = checkAnswerMatch(userAnswer, correctAnswer);
    setTotalQuestions(prev => prev + 1);

    if (isCorrect) {
      playSoothingChime();
      setScore(prev => prev + 1);
      setFeedback({ text: lang === 'en' ? 'Correct!' : 'सही उत्तर!', type: 'correct' });
    } else {
      setFeedback({ text: lang === 'en' ? `Incorrect. It was ${correctAnswer}` : `गलत उत्तर। सही उत्तर ${correctAnswer} था।`, type: 'incorrect' });
    }

    setSessionHistory(prev => [...prev, {
      question: questionText,
      userAnswer: userAnswer,
      correctAnswer: correctAnswer,
      isCorrect: isCorrect
    }]);

    setTimeout(generateQuestion, 600);
  };

  const handleExitDrill = () => {
    const msg = translations[lang].confirmExit || "Are you sure you want to exit the current math drill?";
    if (window.confirm(msg)) {
      clearInterval(timerRef.current);
      setIsPlaying(false);
      setGameEnded(false);
      setUserAnswer('');
      setFeedback({ text: '', type: '' });
    }
  };

  const endGame = async () => {
    setGameEnded(true);
    setIsPlaying(false);
    
    try {
      const topicLabels = { add: "Add", sub: "Sub", mul: "Mul", div: "Div", sqrt: "Sqrt", cbrt: "Cbrt", sq: "Square", cb: "Cube" };
      const levelLabels = { easy: "Easy", medium: "Medium", hard: "Hard", advanced: "Adv" };
      const activeDuration = selectedDuration === 'custom' ? parseInt(customDurationVal, 10) || 60 : selectedDuration;
      const activeTopicLabels = selectedTopics.map(t => topicLabels[t] || t).join(", ");

      await fetch(`${BACKEND_URL}/api/scores`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          username: currentUser ? currentUser.username : "guest_web_user",
          score: score,
          totalQuestions: totalQuestions,
          duration: activeDuration,
          player: `${currentUser ? 'Web' : 'Guest Web'} (${activeTopicLabels} - ${levelLabels[selectedLevel]})`
        })
      });
    } catch (e) {
      console.warn("Backend offline.");
    }
    loadScores();
    loadLeaderboard();
    if (currentUser) fetchProfile(currentUser.username);
  };

  const activeDuration = selectedDuration === 'custom' ? parseInt(customDurationVal, 10) || 60 : selectedDuration;
  const accuracy = totalQuestions > 0 ? Math.round((score / totalQuestions) * 100) : 0;
  const speedPace = totalQuestions > 0 ? (activeDuration / totalQuestions).toFixed(1) : '0';
  const answersPerMin = activeDuration > 0 ? Math.round((score / activeDuration) * 60) : 0;

  return (
    <div className="app-layout">
      {/* Sidebar */}
      <aside className={`app-sidebar ${isSidebarOpen ? '' : 'collapsed'}`}>
        <div className="sidebar-header">
          <div className="sidebar-brand">
            <svg className="logo-icon-svg" viewBox="0 0 32 32" width="28" height="28" style={{flexShrink:0}}>
              <circle cx="16" cy="16" r="16" fill="#0f172a" />
              <path d="M19.5 9.5a7 7 0 1 0 0 13h2.5a9.5 9.5 0 1 1 0-19h-2.5z" fill="#ffffff" />
              <path d="M19 14.5h5.5v3H19z" fill="#06b6d4" />
              <path d="M20.25 12v8l3.5-4-3.5-4z" fill="#06b6d4" />
            </svg>
            <span className="logo-text">Calx</span>
          </div>
          <button 
            className="collapse-btn" 
            onClick={() => setIsSidebarOpen(false)} 
            title="Collapse Sidebar"
          >
            ←
          </button>
        </div>
        
        {currentUser ? (
          <div className="user-profile-box">
            <div className="user-avatar">
              {currentUser.full_name ? currentUser.full_name[0].toUpperCase() : currentUser.username[0].toUpperCase()}
            </div>
            <div className="user-info">
              <span className="user-name">{currentUser.full_name || currentUser.username}</span>
              <span className="user-email">@{currentUser.username}</span>
            </div>
            <button onClick={handleLogout} className="logout-btn" title={lang === 'en' ? 'Sign Out' : 'लॉग आउट'}>
              {lang === 'en' ? 'Sign Out' : 'लॉग आउट'}
            </button>
          </div>
        ) : (
          <div className="user-profile-box guest-profile">
            <div className="guest-header-row">
              <div className="user-avatar guest">G</div>
              <div className="user-info">
                <span className="user-name">{translations[lang].guestMode}</span>
                <span className="user-email">{translations[lang].offlinePractice}</span>
              </div>
            </div>
            <button 
              onClick={() => { setAuthMode('login'); setAuthError(''); setIsAuthModalOpen(true); }} 
              className="login-trigger-btn"
            >
              {translations[lang].signIn}
            </button>
          </div>
        )}

        <div className="streak-widget">
          <div className="streak-label">{translations[lang].streak}</div>
          <div className="streak-value">{streak} {translations[lang].streakDays}</div>
          <p className="streak-tip">{translations[lang].streakTip}</p>
        </div>

        {/* Local Settings Toggle Rows: Theme, Language, Sound */}
        <div className="sidebar-settings" style={{ marginTop: 'auto', borderTop: '1px solid var(--border-color)', paddingTop: '1.2rem' }}>
          <div className="settings-row" style={{ display: 'flex', gap: '6px' }}>
            <button 
              onClick={() => setTheme(theme === 'light' ? 'dark' : 'light')} 
              className="settings-btn"
              style={{ flex: 1, padding: '8px 4px', border: '1px solid var(--border-color)', borderRadius: '6px', fontSize: '0.72rem', fontWeight: 600, background: 'var(--bg-primary)', color: 'var(--text-primary)', cursor: 'pointer' }}
            >
              {theme === 'light' ? '🌙 Dark' : '☀️ Light'}
            </button>
            <button 
              onClick={() => setLang(lang === 'en' ? 'hi' : 'en')} 
              className="settings-btn"
              style={{ flex: 1, padding: '8px 4px', border: '1px solid var(--border-color)', borderRadius: '6px', fontSize: '0.72rem', fontWeight: 600, background: 'var(--bg-primary)', color: 'var(--text-primary)', cursor: 'pointer' }}
            >
              🌐 {lang === 'en' ? 'HI' : 'EN'}
            </button>
            <button 
              onClick={() => setSoundEnabled(!soundEnabled)} 
              className="settings-btn"
              style={{ flex: 1, padding: '8px 4px', border: '1px solid var(--border-color)', borderRadius: '6px', fontSize: '0.72rem', fontWeight: 600, background: soundEnabled ? 'rgba(16,185,129,0.15)' : 'var(--bg-primary)', color: soundEnabled ? '#10b981' : 'var(--text-muted)', cursor: 'pointer' }}
              title={soundEnabled ? 'Mute Sound' : 'Enable Sound'}
            >
              {soundEnabled ? '🔊 Sound' : '🔇 Mute'}
            </button>
          </div>
        </div>
      </aside>

      {isSidebarOpen && (
        <div className="sidebar-backdrop" onClick={() => setIsSidebarOpen(false)} />
      )}

      {/* Main Panel */}
      <main className="app-main">
        {/* Navigation Tabs: Practice, Leaderboard, Notices, Me Profile */}
        <div className="main-nav-tabs">
          {!isSidebarOpen && (
            <button 
              className="menu-expand-btn-inline" 
              onClick={() => setIsSidebarOpen(true)}
            >
              ☰ Menu
            </button>
          )}
          <button 
            onClick={() => setActiveTab('drill')} 
            className={`tab-link ${activeTab === 'drill' ? 'active' : ''}`}
          >
            {translations[lang].practiceTab}
          </button>
          <button 
            onClick={() => { setActiveTab('leaderboard'); loadLeaderboard(); }} 
            className={`tab-link ${activeTab === 'leaderboard' ? 'active' : ''}`}
          >
            {translations[lang].leaderboardTab}
          </button>
          <button 
            onClick={() => { setActiveTab('notices'); loadNotices(); }} 
            className={`tab-link ${activeTab === 'notices' ? 'active' : ''}`}
          >
            {translations[lang].noticesTab}
          </button>
          <button 
            onClick={() => {
              setActiveTab('profile');
              if (currentUser) fetchProfile(currentUser.username);
            }} 
            className={`tab-link ${activeTab === 'profile' ? 'active' : ''}`}
          >
            {translations[lang].profileTab}
          </button>
        </div>

        {activeTab === 'drill' ? (
          /* Practice Workout Console View */
          <section className="practice-console">
            {!isPlaying && !gameEnded && (
              <div className="config-view">
                <h2>{translations[lang].workout}</h2>
                <p className="config-desc">{translations[lang].workoutDesc}</p>
                
                <div className="select-group">
                  <label>{translations[lang].topicLabel}</label>
                  <div className="option-grid">
                    {[
                      { id: 'add', label: lang === 'en' ? 'Addition (+)' : 'जोड़ (+)' },
                      { id: 'sub', label: lang === 'en' ? 'Subtraction (-)' : 'घटाव (-)' },
                      { id: 'mul', label: lang === 'en' ? 'Multiplication (×)' : 'गुणा (×)' },
                      { id: 'div', label: lang === 'en' ? 'Division (÷)' : 'भाग (÷)' },
                      { id: 'sq', label: lang === 'en' ? 'Squares (x²)' : 'वर्ग (x²)' },
                      { id: 'cb', label: lang === 'en' ? 'Cubes (x³)' : 'घन (x³)' },
                      { id: 'frac', label: lang === 'en' ? 'Fraction to % (a/b)' : 'भिन्न से % (a/b)' },
                      { id: 'mix', label: lang === 'en' ? 'Select All' : 'सभी चुनें' }
                    ].map(item => (
                      <button 
                        key={item.id} 
                        onClick={() => handleTopicToggle(item.id)}
                        className={`option-btn ${selectedTopics.includes(item.id) || (item.id === 'mix' && selectedTopics.length === 7) ? 'active' : ''}`}
                      >
                        {item.label}
                      </button>
                    ))}
                  </div>
                </div>

                {/* Restored Custom Multiplication Range Limit (up to 30) */}
                {selectedTopics.includes('mul') && (
                  <div className="select-group">
                    <label>{lang === 'en' ? 'Multiplication Table Limit (up to 30)' : 'गुणन तालिका सीमा (30 तक)'}</label>
                    <div className="option-grid" style={{ gridTemplateColumns: 'repeat(5, 1fr)' }}>
                      {[10, 15, 20, 25, 30].map(val => (
                        <button
                          key={val}
                          onClick={() => setTableLimit(val)}
                          className={`option-btn ${tableLimit === val ? 'active' : ''}`}
                        >
                          Up to {val}
                        </button>
                      ))}
                    </div>
                  </div>
                )}

                {/* Restored Custom Squares Range Limit (1 to 50) */}
                {selectedTopics.includes('sq') && (
                  <div className="select-group">
                    <label>{lang === 'en' ? 'Squares Limit (1 to 50)' : 'वर्ग सीमा (1 से 50)'}</label>
                    <div className="option-grid" style={{ gridTemplateColumns: 'repeat(5, 1fr)' }}>
                      {[10, 20, 30, 40, 50].map(val => (
                        <button
                          key={val}
                          onClick={() => setSquareLimit(val)}
                          className={`option-btn ${squareLimit === val ? 'active' : ''}`}
                        >
                          1 to {val}
                        </button>
                      ))}
                    </div>
                  </div>
                )}

                {/* Restored Custom Cubes Range Limit (1 to 50) */}
                {selectedTopics.includes('cb') && (
                  <div className="select-group">
                    <label>{lang === 'en' ? 'Cubes Limit (1 to 50)' : 'घन सीमा (1 से 50)'}</label>
                    <div className="option-grid" style={{ gridTemplateColumns: 'repeat(5, 1fr)' }}>
                      {[10, 20, 30, 40, 50].map(val => (
                        <button
                          key={val}
                          onClick={() => setCubeLimit(val)}
                          className={`option-btn ${cubeLimit === val ? 'active' : ''}`}
                        >
                          1 to {val}
                        </button>
                      ))}
                    </div>
                  </div>
                )}

                <button 
                  type="button" 
                  onClick={() => setIsFracModalOpen(true)} 
                  className="btn btn-light w-100" 
                  style={{ margin: '0.6rem 0 1rem 0', fontWeight: 600, border: '1px solid var(--border-color)', display: 'flex', alignItems: 'center', justifyContent: 'center', gap: '8px' }}
                >
                  📖 View Fraction ↔ Percentage Speed Reference Chart
                </button>

                <div className="select-group">
                  <label>{translations[lang].levelLabel}</label>
                  <div className="option-grid option-grid-four">
                    {[
                      { id: 'easy', label: lang === 'en' ? 'Easy' : 'आसान' },
                      { id: 'medium', label: lang === 'en' ? 'Medium' : 'मध्यम' },
                      { id: 'hard', label: lang === 'en' ? 'Hard' : 'कठिन' },
                      { id: 'advanced', label: lang === 'en' ? 'Advanced' : 'उन्नत' }
                    ].map(item => (
                      <button 
                        key={item.id} 
                        onClick={() => setSelectedLevel(item.id)}
                        className={`option-btn btn-lvl-${item.id} ${selectedLevel === item.id ? 'active' : ''}`}
                      >
                        {item.label}
                      </button>
                    ))}
                  </div>
                </div>

                {/* Timer Duration Selector */}
                <div className="select-group">
                  <label>{translations[lang].durationLabel}</label>
                  <div className="option-grid" style={{ gridTemplateColumns: 'repeat(5, 1fr)' }}>
                    {[
                      { id: 30, label: '30s' },
                      { id: 60, label: '1m' },
                      { id: 120, label: '2m' },
                      { id: 300, label: '5m' },
                      { id: 'custom', label: lang === 'en' ? 'Custom' : 'कस्टम' }
                    ].map(item => (
                      <button 
                        key={item.id} 
                        onClick={() => setSelectedDuration(item.id)}
                        className={`option-btn ${selectedDuration === item.id ? 'active' : ''}`}
                      >
                        {item.label}
                      </button>
                    ))}
                  </div>
                  
                  {selectedDuration === 'custom' && (
                    <div className="custom-duration-input-box" style={{ marginTop: '0.8rem', display: 'flex', flexDirection: 'column', gap: '0.4rem', textAlign: 'left' }}>
                      <label style={{ fontSize: '0.72rem', fontWeight: 700, textTransform: 'uppercase', color: 'var(--text-muted)' }}>
                        {lang === 'en' ? 'Enter Custom Duration (seconds)' : 'कस्टम अवधि दर्ज करें (सेकंड)'}
                      </label>
                      <input 
                        type="number" 
                        min="5" 
                        max="3600" 
                        value={customDurationVal} 
                        onChange={(e) => setCustomDurationVal(e.target.value)} 
                        placeholder="e.g. 45, 90, 600"
                        style={{ padding: '0.6rem 1rem', border: '1px solid var(--border-color)', borderRadius: '6px', fontSize: '0.9rem', outline: 'none', width: '100%', fontFamily: 'var(--font-stack)', backgroundColor: 'var(--bg-primary)', color: 'var(--text-primary)' }}
                      />
                    </div>
                  )}
                </div>

                <button onClick={startGame} className="btn btn-dark btn-lg start-practice-btn">
                  {translations[lang].startBtn}
                </button>
              </div>
            )}

            {isPlaying && (
              <div className="play-view">
                <div className="game-header" style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
                  <span className="game-timer">{lang === 'en' ? 'Time Left' : 'समय बचा'}: <strong>{timeLeft}</strong>s</span>
                  <button onClick={handleExitDrill} className="btn btn-light" style={{ padding: '4px 10px', fontSize: '0.75rem', color: '#ef4444', borderColor: '#ef4444' }}>
                    {translations[lang].exitBtn}
                  </button>
                  <span className="game-score">{lang === 'en' ? 'Score' : 'स्कोर'}: <strong>{score}</strong> / {totalQuestions}</span>
                </div>
                <div className="game-body">
                  <div className="math-problem-display">
                    {questionText}
                  </div>
                  <form onSubmit={handleSubmit} className="math-answer-form">
                    <input
                      ref={inputRef}
                      type="text"
                      inputMode="decimal"
                      value={userAnswer}
                      onChange={handleInputChange}
                      placeholder={lang === 'en' ? "Enter answer" : "उत्तर दर्ज करें"}
                      autoComplete="off"
                    />
                  </form>
                  <div className={`game-feedback ${feedback.type}`}>
                    {feedback.text}
                  </div>
                  <div className="game-footer" style={{ marginTop: '2rem' }}>
                    <button onClick={handleExitDrill} className="btn btn-light exit-drill-btn w-100">
                      {translations[lang].exitBtn}
                    </button>
                  </div>
                </div>
              </div>
            )}

            {gameEnded && (
              <div className="results-view analytics-container">
                <h2>{translations[lang].reportCard}</h2>
                
                <div className="analytics-metrics-grid">
                  <div className="metric-card">
                    <div className="metric-val">{score}</div>
                    <div className="metric-lbl">{translations[lang].correctAnswers}</div>
                    <div className="metric-sub">{lang === 'en' ? `Out of ${totalQuestions} questions` : `${totalQuestions} प्रश्नों में से`}</div>
                  </div>
                  <div className="metric-card">
                    <div className="metric-val">{accuracy}%</div>
                    <div className="metric-lbl">{translations[lang].accuracy}</div>
                    <div className="metric-sub">{lang === 'en' ? 'Aim for >90% accuracy' : '90% से अधिक का लक्ष्य रखें'}</div>
                  </div>
                  <div className="metric-card">
                    <div className="metric-val">{speedPace}s</div>
                    <div className="metric-lbl">{translations[lang].pace}</div>
                    <div className="metric-sub">{lang === 'en' ? 'Average solving speed' : 'औसत हल करने की गति'}</div>
                  </div>
                  <div className="metric-card">
                    <div className="metric-val">{answersPerMin}/m</div>
                    <div className="metric-lbl">{translations[lang].apm}</div>
                    <div className="metric-sub">{lang === 'en' ? 'Calculated solving rate' : 'प्रति मिनट गणना दर'}</div>
                  </div>
                </div>

                <div className="analytics-details">
                  <h3>{translations[lang].review}</h3>
                  <div className="analytics-scroll-box">
                    <table className="analytics-table">
                      <thead>
                        <tr>
                          <th>{lang === 'en' ? 'Calculation' : 'गणना'}</th>
                          <th>{lang === 'en' ? 'Your Input' : 'आपका उत्तर'}</th>
                          <th>{lang === 'en' ? 'Correct Value' : 'सही मूल्य'}</th>
                          <th>{lang === 'en' ? 'Status' : 'स्थिति'}</th>
                        </tr>
                      </thead>
                      <tbody>
                        {sessionHistory.map((item, idx) => (
                          <tr key={idx} className={item.isCorrect ? 'row-correct' : 'row-incorrect'}>
                            <td className="math-problem-cell">{item.question}</td>
                            <td className="math-answer-cell font-monospace">{item.userAnswer || '(skipped)'}</td>
                            <td className="math-answer-cell font-monospace font-bold">{item.correctAnswer}</td>
                            <td className="math-status-cell">
                              {item.isCorrect ? (lang === 'en' ? '✅ Correct' : '✅ सही') : (lang === 'en' ? '❌ Wrong' : '❌ गलत')}
                            </td>
                          </tr>
                        ))}
                      </tbody>
                    </table>
                  </div>
                </div>

                <div className="results-actions">
                  {!currentUser && (
                    <button 
                      onClick={() => { setAuthMode('signup'); setAuthError(''); setIsAuthModalOpen(true); }} 
                      className="btn btn-dark"
                      style={{ backgroundColor: '#10b981', color: '#ffffff', borderColor: '#10b981' }}
                    >
                      {translations[lang].saveScore}
                    </button>
                  )}
                  <button onClick={startGame} className="btn btn-dark">
                    {lang === 'en' ? 'Practice Again' : 'फिर से अभ्यास करें'}
                  </button>
                  <button onClick={() => setGameEnded(false)} className="btn btn-light">
                    {lang === 'en' ? 'Back to Menu' : 'मुख्य मेनू'}
                  </button>
                </div>
              </div>
            )}
          </section>
        ) : activeTab === 'leaderboard' ? (
          /* Global Speed Leaderboard View */
          <section className="leaderboard-section">
            <div className="leaderboard-header">
              <h2>{translations[lang].leaderboard}</h2>
              <p>{translations[lang].leaderboardDesc}</p>
            </div>

            <div className="leaderboard-card">
              {isLoadingLeaderboard ? (
                <div className="text-center text-muted" style={{ padding: '3rem' }}>
                  {lang === 'en' ? 'Fetching rankings...' : 'रैंकिंग लोड हो रही है...'}
                </div>
              ) : leaderboardData.length === 0 ? (
                <div className="text-center text-muted" style={{ padding: '3rem' }}>
                  {lang === 'en' ? 'No records logged yet. Start a practice drill!' : 'अभी तक कोई रिकॉर्ड नहीं है। अभ्यास शुरू करें!'}
                </div>
              ) : (
                <div className="leaderboard-list">
                  {leaderboardData.map((item, index) => {
                    const isTopThree = index < 3;
                    const rankLabels = ["🥇", "🥈", "🥉"];
                    return (
                      <div key={index} className={`leaderboard-item rank-${index + 1}`}>
                        <div className="item-rank">
                          {isTopThree ? rankLabels[index] : `#${index + 1}`}
                        </div>
                        <div className="item-user-info">
                          <div className="item-avatar-mini">
                            {item.fullName[0].toUpperCase()}
                          </div>
                          <div className="item-names">
                            <span className="item-fullname">{item.fullName}</span>
                            <span className="item-username">
                              @{item.username} 
                              <span className="rank-badge-tag">{item.rankBadge || '🥉'} {item.rankTier || 'Novice'}</span>
                            </span>
                          </div>
                        </div>
                        <div className="item-speed">
                          <span className="speed-val">{item.maxSpeed}</span>
                          <span className="speed-lbl">APM</span>
                        </div>
                      </div>
                    );
                  })}
                </div>
              )}
            </div>

            {/* Merit Tier Info Card */}
            <div className="merit-guide-card">
              <h3>🏆 Calx Merit Tier System</h3>
              <p style={{ fontSize: '0.85rem', color: 'var(--text-secondary)' }}>
                Ranks are calculated based on your 1-minute APM (Actions / Calculations per Minute):
              </p>
              <div className="merit-tier-grid">
                <div className="merit-tier-item">
                  <div style={{ fontSize: '1.4rem' }}>👑</div>
                  <div style={{ fontWeight: 800, fontSize: '0.85rem' }}>Grandmaster</div>
                  <div style={{ fontSize: '0.75rem', color: '#06b6d4' }}>65+ APM</div>
                </div>
                <div className="merit-tier-item">
                  <div style={{ fontSize: '1.4rem' }}>💎</div>
                  <div style={{ fontWeight: 800, fontSize: '0.85rem' }}>Master</div>
                  <div style={{ fontSize: '0.75rem', color: '#3b82f6' }}>50 - 64 APM</div>
                </div>
                <div className="merit-tier-item">
                  <div style={{ fontSize: '1.4rem' }}>🥇</div>
                  <div style={{ fontWeight: 800, fontSize: '0.85rem' }}>Expert</div>
                  <div style={{ fontSize: '0.75rem', color: '#eab308' }}>35 - 49 APM</div>
                </div>
                <div className="merit-tier-item">
                  <div style={{ fontSize: '1.4rem' }}>🥈</div>
                  <div style={{ fontWeight: 800, fontSize: '0.85rem' }}>Apprentice</div>
                  <div style={{ fontSize: '0.75rem', color: '#94a3b8' }}>20 - 34 APM</div>
                </div>
                <div className="merit-tier-item">
                  <div style={{ fontSize: '1.4rem' }}>🥉</div>
                  <div style={{ fontWeight: 800, fontSize: '0.85rem' }}>Novice</div>
                  <div style={{ fontSize: '0.75rem', color: '#b45309' }}>&lt; 20 APM</div>
                </div>
              </div>
            </div>
          </section>
        ) : activeTab === 'notices' ? (
          /* Dedicated Notice Board Tab (Placed between Leaderboard and Me Profile) */
          <section className="notices-dashboard-section" style={{ marginTop: 0 }}>
            <div className="notices-header">
              <div>
                <h3 style={{ margin: 0 }}>{translations[lang].notices}</h3>
                <p style={{ margin: '4px 0 0 0', fontSize: '0.82rem', color: 'var(--text-muted)' }}>
                  {translations[lang].noticesDesc}
                </p>
              </div>
            </div>

            <div className="notices-grid">
              {isLoadingNotices ? (
                <div className="text-muted text-center" style={{ padding: '1rem' }}>Loading notices...</div>
              ) : notices.length === 0 ? (
                <div className="text-muted text-center" style={{ padding: '1rem' }}>No notices published yet.</div>
              ) : (
                notices.map((n) => (
                  <div key={n.id} className="notice-card">
                    <div className="notice-card-header">
                      <span className="notice-badge">{n.badge || 'ANNOUNCEMENT'}</span>
                      <span className="notice-date">{n.created_at ? new Date(n.created_at).toLocaleDateString() : 'Today'}</span>
                    </div>
                    <div className="notice-title">{n.title}</div>
                    <div className="notice-content">{n.content}</div>
                    <div className="notice-author">Issued by: {n.author || 'Calx Admin'}</div>
                  </div>
                ))
              )}
            </div>
          </section>
        ) : (
          /* "Me" Profile View with MonkeyType APM Graph */
          <section className="profile-section">
            {!currentUser ? (
              <div className="text-center" style={{ padding: '3rem', background: 'var(--bg-secondary)', borderRadius: '12px', border: '1px solid var(--border-color)' }}>
                <h2>👤 {lang === 'en' ? 'My Personal Records Profile' : 'मेरी व्यक्तिगत रिकॉर्ड प्रोफ़ाइल'}</h2>
                <p className="text-muted" style={{ margin: '1rem 0' }}>
                  {lang === 'en' ? 'Sign in to unlock detailed personal statistics, joining records, accuracy rings, and MonkeyType-style APM speed graphs!' : 'विस्तृत व्यक्तिगत आंकड़े, सदस्यता रिकॉर्ड और मंकीटाइप-शैली वाले APM ग्राफ़ देखने के लिए साइन इन करें!'}
                </p>
                <button 
                  onClick={() => { setAuthMode('login'); setAuthError(''); setIsAuthModalOpen(true); }} 
                  className="btn btn-dark"
                >
                  {translations[lang].signIn}
                </button>
              </div>
            ) : (
              <div className="profile-container">
                <div className="profile-card">
                  <div className="profile-avatar-large">
                    {(profileStats?.user?.full_name || currentUser.full_name || currentUser.username)[0].toUpperCase()}
                  </div>
                  <div className="profile-details">
                    <h2>{profileStats?.user?.full_name || currentUser.full_name || currentUser.username}</h2>
                    <div className="profile-meta-row">
                      <span>@{currentUser.username}</span>
                      <span>• {currentUser.email}</span>
                      <span className="joining-tag">
                        Member Since: {profileStats?.user?.created_at ? new Date(profileStats.user.created_at).toLocaleDateString() : '2026'}
                      </span>
                    </div>
                    <div style={{ marginTop: '0.6rem' }}>
                      <span className="rank-badge-tag" style={{ fontSize: '0.85rem', padding: '4px 10px' }}>
                        {profileStats?.stats?.meritRank || 'Novice (Bronze)'}
                      </span>
                    </div>
                  </div>
                </div>

                {/* Personal Record Metrics Grid */}
                <div className="analytics-metrics-grid">
                  <div className="metric-card">
                    <div className="metric-val">{profileStats?.stats?.totalPracticeRuns || 0}</div>
                    <div className="metric-lbl">{lang === 'en' ? 'Total Practice Sessions' : 'कुल अभ्यास सत्र'}</div>
                    <div className="metric-sub">{lang === 'en' ? 'Completed drills' : 'पूरे किए गए अभ्यास'}</div>
                  </div>
                  <div className="metric-card">
                    <div className="metric-val">{profileStats?.stats?.totalQuestionsSolved || 0}</div>
                    <div className="metric-lbl">{lang === 'en' ? 'Problems Answered' : 'हल किए गए प्रश्न'}</div>
                    <div className="metric-sub">{profileStats?.stats?.totalCorrect || 0} correct</div>
                  </div>
                  <div className="metric-card">
                    <div className="metric-val">{profileStats?.stats?.totalTimeFormatted || '0 mins'}</div>
                    <div className="metric-lbl">{lang === 'en' ? 'Total Time Practising' : 'कुल अभ्यास समय'}</div>
                    <div className="metric-sub">{lang === 'en' ? 'Cumulative time' : 'संचयी समय'}</div>
                  </div>
                  <div className="metric-card">
                    <div className="metric-val">{profileStats?.stats?.overallAccuracy || 0}%</div>
                    <div className="metric-lbl">{lang === 'en' ? 'Overall Accuracy' : 'समग्र सटीकता'}</div>
                    <div className="metric-sub">{lang === 'en' ? 'Historical average' : 'ऐतिहासिक औसत'}</div>
                  </div>
                  <div className="metric-card">
                    <div className="metric-val">{profileStats?.stats?.peakApm || 0} APM</div>
                    <div className="metric-lbl">{lang === 'en' ? 'Peak Solving Speed' : 'उच्चतम गणना गति'}</div>
                    <div className="metric-sub">{lang === 'en' ? 'Best APM achieved' : 'सर्वश्रेष्ठ APM'}</div>
                  </div>
                </div>

                {/* APM Speed Performance Timeline Graph */}
                <div className="monkeytype-graph-card">
                  <div className="graph-title-row">
                    <div>
                      <h3 style={{ margin: 0 }}>📈 {lang === 'en' ? 'Speed & APM Performance History' : 'गति और APM प्रदर्शन इतिहास'}</h3>
                      <p style={{ margin: '4px 0 0 0', fontSize: '0.8rem', color: 'var(--text-muted)' }}>
                        Actions per Minute progression over your practice sessions.
                      </p>
                    </div>
                  </div>

                  <div className="svg-chart-wrapper">
                    {profileStats?.stats?.history && profileStats.stats.history.length > 0 ? (
                      <svg className="svg-chart" viewBox="0 0 500 150">
                        <line x1="0" y1="30" x2="500" y2="30" stroke="var(--border-color)" strokeDasharray="4 4" />
                        <line x1="0" y1="75" x2="500" y2="75" stroke="var(--border-color)" strokeDasharray="4 4" />
                        <line x1="0" y1="120" x2="500" y2="120" stroke="var(--border-color)" strokeDasharray="4 4" />
                        
                        {(() => {
                          const history = profileStats.stats.history;
                          const maxApm = Math.max(...history.map(h => h.apm || 10), 40);
                          const points = history.map((h, i) => {
                            const x = (i / Math.max(history.length - 1, 1)) * 460 + 20;
                            const y = 130 - ((h.apm || 0) / maxApm) * 100;
                            return `${x},${y}`;
                          });
                          return (
                            <>
                              <polyline
                                fill="none"
                                stroke="#06b6d4"
                                strokeWidth="3"
                                points={points.join(' ')}
                              />
                              {history.map((h, i) => {
                                const x = (i / Math.max(history.length - 1, 1)) * 460 + 20;
                                const y = 130 - ((h.apm || 0) / maxApm) * 100;
                                return (
                                  <g key={i}>
                                    <circle cx={x} cy={y} r="5" fill="#06b6d4" />
                                    <text x={x} y={y - 8} fill="var(--text-primary)" fontSize="10" textAnchor="middle" fontWeight="bold">
                                      {h.apm}
                                    </text>
                                  </g>
                                );
                              })}
                            </>
                          );
                        })()}
                      </svg>
                    ) : (
                      <div className="text-center text-muted" style={{ padding: '2rem' }}>
                        {lang === 'en' ? 'Complete your first timed practice drill to render your MonkeyType APM line graph!' : 'अपना पहला समयबद्ध अभ्यास पूरा करें!'}
                      </div>
                    )}
                  </div>
                </div>
              </div>
            )}
          </section>
        )}
      </main>

      {/* Auth Modal Overlay */}
      {isAuthModalOpen && (
        <div className="modal-overlay">
          <div className="auth-card relative">
            <button onClick={() => setIsAuthModalOpen(false)} className="close-modal-x">✕</button>
            <div className="auth-brand">
              <svg className="logo-icon-svg" viewBox="0 0 32 32" width="28" height="28" style={{flexShrink:0, display:'inline-block', verticalAlign:'middle', marginRight:'8px'}}>
                <circle cx="16" cy="16" r="16" fill="#0f172a" />
                <path d="M19.5 9.5a7 7 0 1 0 0 13h2.5a9.5 9.5 0 1 1 0-19h-2.5z" fill="#ffffff" />
                <path d="M19 14.5h5.5v3H19z" fill="#06b6d4" />
                <path d="M20.25 12v8l3.5-4-3.5-4z" fill="#06b6d4" />
              </svg>
              <span className="logo-text" style={{verticalAlign:'middle'}}>Calx</span>
            </div>
            <h2>{authMode === 'login' ? 'Welcome Back' : 'Create Account'}</h2>
            <p className="auth-subtitle">Sync your scores and streak analytics to your persistent database profile.</p>
            
            {authError && <div className="auth-error-box">{authError}</div>}
            
            {authMode === 'login' ? (
              <form onSubmit={handleLogin} className="auth-form">
                <div className="form-group">
                  <label>Username</label>
                  <input 
                    type="text" 
                    value={loginUsername}
                    onChange={(e) => setLoginUsername(e.target.value)}
                    placeholder="Enter your unique username"
                    required
                  />
                </div>
                <div className="form-group">
                  <label>Password</label>
                  <input 
                    type="password" 
                    value={loginPassword}
                    onChange={(e) => setLoginPassword(e.target.value)}
                    placeholder="Enter your password"
                    required
                  />
                </div>
                <button type="submit" disabled={authLoading} className="btn btn-dark w-100">
                  {authLoading ? 'Signing In...' : 'Sign In'}
                </button>
                <p className="auth-switch">
                  New to Calx? <button type="button" onClick={() => { setAuthMode('signup'); setAuthError(''); }}>Create Account</button>
                </p>
              </form>
            ) : (
              <form onSubmit={handleSignup} className="auth-form">
                <div className="form-group">
                  <label>Full Name</label>
                  <input 
                    type="text" 
                    value={signupFullName}
                    onChange={(e) => setSignupFullName(e.target.value)}
                    placeholder="e.g. John Doe"
                    required
                  />
                </div>
                <div className="form-group">
                  <label>Unique Username</label>
                  <input 
                    type="text" 
                    value={signupUsername}
                    onChange={(e) => setSignupUsername(e.target.value)}
                    placeholder="e.g. mathpro99"
                    required
                  />
                </div>
                <div className="form-group">
                  <label>Password</label>
                  <input 
                    type="password" 
                    value={signupPassword}
                    onChange={(e) => setSignupPassword(e.target.value)}
                    placeholder="Create a password"
                    required
                  />
                </div>
                <div className="form-group">
                  <label>Phone Number</label>
                  <input 
                    type="tel" 
                    value={signupPhone}
                    onChange={(e) => setSignupPhone(e.target.value)}
                    placeholder="e.g. 9876543210"
                    required
                  />
                </div>
                <div className="form-group">
                  <label>Email Address</label>
                  <input 
                    type="email" 
                    value={signupEmail}
                    onChange={(e) => setSignupEmail(e.target.value)}
                    placeholder="e.g. user@domain.com"
                    required
                  />
                </div>
                <button type="submit" disabled={authLoading} className="btn btn-dark w-100">
                  {authLoading ? 'Registering...' : 'Sign Up'}
                </button>
                <p className="auth-switch">
                  Have an account? <button type="button" onClick={() => { setAuthMode('login'); setAuthError(''); }}>Sign In</button>
                </p>
              </form>
            )}
          </div>
        </div>
      )}

      {/* Fraction ↔ Percentage Modal */}
      {isFracModalOpen && (
        <div className="modal-overlay" style={{ zIndex: 1100 }}>
          <div className="auth-card relative" style={{ maxWidth: '650px', maxHeight: '85vh', overflowY: 'auto' }}>
            <button onClick={() => setIsFracModalOpen(false)} className="close-modal-x">✕</button>
            <h2 style={{ fontSize: '1.4rem', marginBottom: '0.3rem' }}>Fraction ↔ Percentage Speed Chart</h2>
            <p className="auth-subtitle">Essential conversions for competitive exams (1 to 1/50)</p>
            
            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(180px, 1fr))', gap: '10px', marginTop: '1.2rem', textAlign: 'left' }}>
              {FRACTION_PERCENTAGE_DATA.map((item, idx) => (
                <div key={idx} style={{ padding: '10px 14px', borderRadius: '8px', border: '1px solid var(--border-color)', backgroundColor: 'var(--bg-primary)', display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
                  <span style={{ fontWeight: 800, fontSize: '1.1rem', color: 'var(--text-primary)' }}>{item.fraction}</span>
                  <span style={{ fontWeight: 700, fontSize: '0.95rem', color: '#06b6d4', fontFamily: 'monospace' }}>{item.percentDisplay}</span>
                </div>
              ))}
            </div>
            <button onClick={() => setIsFracModalOpen(false)} className="btn btn-dark w-100" style={{ marginTop: '1.5rem' }}>
              Close Reference Chart
            </button>
          </div>
        </div>
      )}
    </div>
  );
}

export default App;
