class AppStrings {
  // English
  static const Map<String, String> _en = {
    'personalizeTitle': 'Personalize Your Experience',
    'personalizeDescription':
        'Choose your preferred theme and language to get started with a comfortable, tailored experience that suits your style.',
    'language': 'Language',
    'theme': 'Theme',
    'english': 'English',
    'arabic': 'Arabic',
    'letStart': "Let's start",
    'next': 'Next',
    'back': 'Back',
    'skip': 'Skip',
    'getStarted': 'Get started',
    'onboardingTitle1': 'Find Events That Inspire You',
    'onboardingDesc1':
        'Dive into a world of events crafted to fit your unique interests. Whether you\'re into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you.',
    'onboardingTitle2': 'Effortless Event Planning',
    'onboardingDesc2':
        'Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we\'ve got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.',
    'onboardingTitle3': 'Connect with Friends & Share Moments',
    'onboardingDesc3':
        'Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.',
    'loginToYourAccount': 'Login to your account',
    'createYourAccount': 'Create your account',
    'enterYourName': 'Enter your name',
    'enterYourEmail': 'Enter your email',
    'enterYourPassword': 'Enter your password',
    'confirmYourPassword': 'Confirm your password',
    'forgetPasswordQuestion': 'Forget Password?',
    'login': 'Login',
    'signUp': 'Sign up',
    'signup': 'Signup',
    'dontHaveAccount': 'Don’t have an account ? ',
    'alreadyHaveAccount': 'Already have an account? ',
    'or': 'Or',
    'loginWithGoogle': 'Login with Google',
    'signUpWithGoogle': 'Sign up with Google',
    'forgetPassword': 'Forget Password',
    'resetPassword': 'Reset password',
  };

  // Arabic
  static const Map<String, String> _ar = {
    'personalizeTitle': 'خصص تجربتك',
    'personalizeDescription':
        'اختر المظهر واللغة المفضلة لديك للبدء بتجربة مريحة ومخصصة تناسب أسلوبك.',
    'language': 'اللغة',
    'theme': 'المظهر',
    'english': 'English',
    'arabic': 'العربية',
    'letStart': 'ابدأ الآن',
    'getStarted': 'ابدأ الآن',
    'next': 'التالي',
    'back': 'السابق',
    'skip': 'تخطي',
    'onboardingTitle1': 'اكتشف الفعاليات التي تلهمك',
    'onboardingDesc1':
        'انغمس في عالم من الفعاليات المصممة لتناسب اهتماماتك الفريدة. سواء كنت من محبي الموسيقى الحية أو ورش العمل الفنية أو التواصل المهني أو اكتشاف تجارب جديدة، لدينا ما يناسب الجميع.',
    'onboardingTitle2': 'تنظيم فعاليات بكل سهولة',
    'onboardingDesc2':
        'تخلص من عناء تنظيم الفعاليات مع أدوات التخطيط المتكاملة لدينا. من إعداد الدعوات وإدارة الردود إلى جدولة التذكيرات وتنسيق التفاصيل، وفرنا لك كل ما تحتاجه.',
    'onboardingTitle3': 'تواصل مع الأصدقاء وشارك اللحظات',
    'onboardingDesc3':
        'اجعل كل حدث لا يُنسى من خلال مشاركة التجربة مع الآخرين. تتيح لك منصتنا دعوة الأصدقاء وإبقاء الجميع على اطلاع والاحتفال باللحظات معاً.',
    'loginToYourAccount': 'تسجيل الدخول إلى حسابك',
    'createYourAccount': 'إنشاء حساب جديد',
    'enterYourName': 'أدخل اسمك',
    'enterYourEmail': 'أدخل بريدك الإلكتروني',
    'enterYourPassword': 'أدخل كلمة المرور',
    'confirmYourPassword': 'تأكيد كلمة المرور',
    'forgetPasswordQuestion': 'نسيت كلمة المرور؟',
    'login': 'تسجيل الدخول',
    'signUp': 'إنشاء حساب',
    'signup': 'إنشاء حساب',
    'dontHaveAccount': 'ليس لديك حساب؟ ',
    'alreadyHaveAccount': 'هل لديك حساب بالفعل؟ ',
    'or': 'أو',
    'loginWithGoogle': 'تسجيل الدخول عبر Google',
    'signUpWithGoogle': 'إنشاء حساب عبر Google',
    'forgetPassword': 'نسيت كلمة المرور',
    'resetPassword': 'إعادة تعيين كلمة المرور',
  };

  static String get(String key, String languageCode) {
    if (languageCode == 'ar') {
      return _ar[key] ?? key;
    }
    return _en[key] ?? key;
  }
}
