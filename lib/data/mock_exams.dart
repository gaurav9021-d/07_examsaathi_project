// lib/data/mock_exams.dart

final List<Map<String, dynamic>> mockExamsData = [
  {
    "id": "exam_001",
    "name": "GATE 2027",
    "conductingBody": "IIT / IISc",
    "category": "Engineering",
    "vacancies": "15,000+",
    "statusLabel": "Active",
    "isAlertStatus": false,
    "description": "Graduate Aptitude Test in Engineering. Crucial for M.Tech admissions and direct recruitment into top PSUs (Public Sector Undertakings).",
    "eligibility": {
      "ageLimit": "No strict upper age limit.",
      "qualification": "Currently in 3rd year or higher of any undergraduate degree program (B.Tech/B.E).",
      "streamsAllowed": ["Data Science & AI", "Computer Science", "Mechanical", "Electrical", "Civil"]
    },
    "importantDates": {
      "notification": "August 2026",
      "formStart": "September 2026",
      "lastDate": "October 2026",
      "examDate": "February 2027"
    },
    "links": {
      "officialWebsite": "https://gate.iitk.ac.in",
      "directRegistration": "https://goaps.iitk.ac.in/login"
    },
    "formFillingGuide": [
      {
        "stepNumber": 1,
        "title": "GOAPS Registration",
        "description": "Register on the GOAPS portal using your Name, Email, and Mobile number to generate an Enrollment ID.",
        "warning": "Ensure the email ID is permanent as all OTPs will be sent here."
      },
      {
        "stepNumber": 2,
        "title": "Application Form & College Details",
        "description": "Enter your personal details, engineering college pin code, and graduation year.",
        "warning": null
      },
      {
        "stepNumber": 3,
        "title": "Upload Strict Dimension Images",
        "description": "Upload your recent photograph and a clear picture of your signature.",
        "warning": "Do not wear spectacles in the photo. Background must be pure white."
      }
    ],
    "requiredDocuments": [
      {"name": "Passport Size Photo", "format": "JPEG", "maxSize": "50KB"},
      {"name": "Signature Image", "format": "JPEG", "maxSize": "50KB"},
      {"name": "Category Certificate (if applicable)", "format": "PDF", "maxSize": "500KB"}
    ]
  },
  {
    "id": "exam_002",
    "name": "SSC CGL 2026",
    "conductingBody": "Staff Selection Commission",
    "category": "Govt Jobs",
    "vacancies": "17,727+",
    "statusLabel": "APPLICATION ACTIVE",
    "isAlertStatus": false,
    "description": "Combined Graduate Level Examination for Group B and Group C posts in various ministries and departments of the Government of India.",
    "eligibility": {
      "ageLimit": "18 to 32 Years (Age relaxation applies for OBC/SC/ST).",
      "qualification": "Bachelor's Degree from a recognized University.",
      "streamsAllowed": ["All Streams"]
    },
    "importantDates": {
      "notification": "May 2026",
      "formStart": "June 2026",
      "lastDate": "July 2026",
      "examDate": "September 2026"
    },
    "links": {
      "officialWebsite": "https://ssc.gov.in",
      "directRegistration": "https://ssc.gov.in/candidate-portal/login"
    },
    "formFillingGuide": [
      {
        "stepNumber": 1,
        "title": "New OTR Creation",
        "description": "Create a One-Time Registration (OTR) profile on the new SSC domain. Validate Aadhar and basic details.",
        "warning": "Old ssc.nic.in credentials will not work. You must create a new OTR."
      },
      {
        "stepNumber": 2,
        "title": "Live Photo Capture",
        "description": "Use your laptop webcam or the official SSC mobile app to capture a live photograph.",
        "warning": "The system will reject blurry live photos. Ensure good lighting."
      },
      {
        "stepNumber": 3,
        "title": "Center Preference & Fee",
        "description": "Select 3 preferred exam centers in the same region and pay the 100 INR fee via UPI.",
        "warning": null
      }
    ],
    "requiredDocuments": [
      {"name": "Live Webcam Photo", "format": "Live Capture", "maxSize": "N/A"},
      {"name": "Scanned Signature", "format": "JPEG", "maxSize": "20KB"}
    ]
  },
  {
    "id": "exam_003",
    "name": "UPSC CSE 2026",
    "conductingBody": "UPSC",
    "category": "Govt Jobs",
    "vacancies": "1,055 Vacancies",
    "statusLabel": "REGISTRATION CLOSES IN 2 DAYS",
    "isAlertStatus": true,
    "description": "Civil Services Examination for recruitment to IAS, IPS, IFS, and other central services.",
    "eligibility": {
      "ageLimit": "21 to 32 Years (General Category).",
      "qualification": "A degree from a recognized university.",
      "streamsAllowed": ["All Streams"]
    },
    "importantDates": {
      "notification": "February 2026",
      "formStart": "February 2026",
      "lastDate": "March 2026",
      "examDate": "May 2026"
    },
    "links": {
      "officialWebsite": "https://upsc.gov.in",
      "directRegistration": "https://upsconline.nic.in/upsc/OTRP/"
    },
    "formFillingGuide": [
      {
        "stepNumber": 1,
        "title": "Part-I Registration",
        "description": "Fill out basic personal details and claim category/age relaxations if applicable.",
        "warning": null
      },
      {
        "stepNumber": 2,
        "title": "Part-II Registration",
        "description": "Pay the application fee, select the examination center, and upload images.",
        "warning": "Center allocation is 'First Apply, First Allot'. Don't wait for the last date."
      },
      {
        "stepNumber": 3,
        "title": "Photo ID Upload",
        "description": "Upload a scanned copy of your chosen Photo ID (Aadhar, PAN, Voter ID).",
        "warning": "The ID format MUST be in PDF, unlike the photo and signature which are JPEG."
      }
    ],
    "requiredDocuments": [
      {"name": "Passport Photo", "format": "JPEG", "maxSize": "300KB"},
      {"name": "Signature", "format": "JPEG", "maxSize": "300KB"},
      {"name": "Photo ID Card", "format": "PDF", "maxSize": "300KB"}
    ]
  }
];
