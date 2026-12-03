# BIGNxt website content. Edit here, then run build.ps1.  Saved as UTF-8; avoid double quotes and dollar signs inside text.

$Site = @{
  name      = "BIGNxt"
  baseUrl   = "https://bignxt.com"
  tagline   = "Your next starts now"
  phone     = "+971 56 148 1048"
  whatsapp  = "971561481048"
  email     = "contact@bignxt.com"
  lms       = "https://lms.bignxt.com/"
  bachelors = "https://thebigacademy.com"
  instagram = "https://www.instagram.com/bignxt_edu"
  linkedin  = "https://www.linkedin.com/company/bignxt/"
  applyBy   = "20 December 2026"
  year      = "2026"
}

$Levels = [ordered]@{
  mba         = "MBA"
  masters     = "Master's"
  doctorate   = "Doctorate"
  pgdiploma   = "PG Diploma"
}
$Fields = [ordered]@{
  business   = "Business & Leadership"
  "ai-data"  = "AI & Data Science"
  fintech    = "FinTech & Finance"
  healthcare = "Healthcare"
  computing  = "Computing & Technology"
}

$Countries = @("United Arab Emirates","Saudi Arabia","Kuwait","Qatar","Oman","Bahrain","Nigeria","Kenya","Ghana","Zambia","Zimbabwe","Rwanda","Tanzania","Uganda","South Africa","Morocco","Cameroon","Egypt","India","United Kingdom","Other")

# ---------------------------------------------------------------- universities
$Unis = [ordered]@{
  gem = @{
    key="gem"; slug="gem-alpine-business-school"; name="GEM Alpine Business School"; short="GEM"; country="France"
    logo="gem.png"; degree="European degree"
    tagline="A leading French business school with the rare AMBA, EQUIS and AACSB triple accreditation."
    h1="GEM Alpine Business School: online master's degrees"
    desc="Study an online European master's from GEM Alpine Business School, a triple-accredited French business school. Global business, AI and data science, and FinTech."
    about=@(
      "GEM Alpine Business School is a French business school founded in 1984, known for combining rigorous research with practical, innovation-driven programmes. BIGNxt works with GEM to bring three of its master's programmes online for working professionals.",
      "The school holds the three most respected international business-school accreditations, which is why employers and recruiters around the world recognise the name."
    )
    stats=@( @{k="49,000+";v="alumni across 130+ countries"}, @{k="~600";v="faculty members, 92% holding a PhD"}, @{k="3";v="international accreditations: AMBA, EQUIS and AACSB"} )
    recog=@(
      @{h="AMBA";d="Recognises outstanding postgraduate business education."},
      @{h="EQUIS";d="Acknowledges high standards in teaching, research and international engagement."},
      @{h="AACSB";d="Recognised for excellence in business education worldwide."} )
    memb="The school is a member of the Conférence des Grandes Ecoles (CGE) and the Conférence des Directeurs d'Écoles Françaises de Management (CDEFM)."
    faq=@(
      @{q="What is it like to study at GEM Alpine Business School?";a="Programmes blend academic theory with real-world application. Teaching is built around leadership in a global economy, with a capstone project at the end of each degree."},
      @{q="Are the GEM programmes suitable for working professionals?";a="Yes. All three programmes are delivered online in a flexible format designed around full-time work."},
      @{q="Will I have access to faculty and academic support?";a="Yes. You learn from the school's faculty and have a dedicated course coordinator for academic planning and progress."} )
  }
  rru = @{
    key="rru"; slug="royal-roads-university"; name="Royal Roads University"; short="Royal Roads"; country="Canada"
    logo="rru.png"; degree="Canadian degree"
    tagline="Applied, experiential learning and a Canadian master's built for leaders."
    h1="Royal Roads University: Canadian MBA in Executive Management"
    desc="Earn a Canadian MBA in Executive Management from Royal Roads University with BIGNxt. One year, seven areas of focus, designed for mid- to senior-level professionals."
    about=@(
      "Since 1995, Royal Roads University has built a reputation for applied learning, innovation and leadership. Its programmes focus on practical, real-world skills combined with global perspective.",
      "Through BIGNxt, working professionals can take the Royal Roads MBA in Executive Management, a one-year programme with seven areas of focus."
    )
    stats=@( @{k="1995";v="year Royal Roads University was founded"}, @{k="7";v="areas of focus to specialise your MBA"}, @{k="1 year";v="to complete the programme"} )
    recog=@()
    memb=""
    faq=@(
      @{q="What is the learning style at Royal Roads University?";a="Experiential learning: theory is combined with practical, real-world problem solving so you can apply ideas to your own organisation."},
      @{q="Can students work on real-world projects?";a="Yes. Project-based learning is central to the approach, and the programme ends with an integrative capstone."},
      @{q="Is Royal Roads suitable for career advancement?";a="The programme is designed for mid- to senior-level professionals ready to step into broader leadership roles." } )
  }
  eug = @{
    key="eug"; slug="european-global-institute-of-innovation-technology"; name="European Global Institute of Innovation & Technology"; seo="European Global Institute (EU Global)"; short="EU Global"; country="Europe"
    logo="eug.png"; degree="European degree"
    tagline="Project-based European master's and doctoral programmes for working professionals."
    h1="European Global Institute of Innovation & Technology: MBA, MS and DBA"
    desc="Online European MBA, MS Data Science & AI, MBA in Health Economics and a Level 8 DBA from the European Global Institute of Innovation & Technology (EU Global)."
    about=@(
      "The European Global Institute of Innovation & Technology (EU Global) is a higher-education institution founded to give global learners a high-quality education that improves employability and global mobility.",
      "Teaching emphasises project-based learning and evidence-based reflection, so that conceptual frameworks are applied to real decisions. A competency lab builds research, entrepreneurial, sustainability and professional skills alongside the degree."
    )
    stats=@( @{k="Level 7";v="master's programmes at 90 ECTS (EQF)"}, @{k="Level 8";v="doctorate, practice-based DBA"}, @{k="12+";v="mini-projects in the MS Data Science & AI"} )
    recog=@()
    memb=""
    faq=@(
      @{q="How are EU Global programmes taught?";a="Through project-based learning with continuous assessment, case studies and a capstone consulting project or dissertation."},
      @{q="Which levels can I study?";a="Master's programmes at EQF Level 7 (90 ECTS) and a doctoral DBA at Level 8."},
      @{q="Is there support with research?";a="DBA learners are assigned a dedicated research supervisor and receive research support throughout." } )
  }
  aiu = @{
    key="aiu"; slug="american-imperial-university"; name="American Imperial University"; short="AIU"; country="USA (Florida)"
    logo="aiu.png"; degree="American degree"
    tagline="US credit-based MBA, MS and DBA programmes from Florida, delivered online."
    h1="American Imperial University: online MBA, MS and DBA"
    desc="Online American MBA, MS in Data Analytics and DBA in Strategic Leadership from American Imperial University, Florida, delivered through BIGNxt."
    about=@(
      "American Imperial University is based in Florida, USA, and specialises in business and leadership studies. Its curriculum blends theory with real-world application to prepare students for global careers.",
      "BIGNxt offers three AIU programmes online: an MBA in International Business, an MS in Data Analytics and a DBA in Strategic Leadership."
    )
    stats=@( @{k="41";v="US credit hours for the MBA and MS"}, @{k="65";v="US credit hours for the DBA"}, @{k="18 months";v="to complete the MBA or MS"} )
    recog=@()
    memb="American Imperial University is authorised by the Florida Department of Education and is a member of the American Accreditation Association (AAA)."
    faq=@(
      @{q="What kind of degree will I earn?";a="An American master's or doctoral degree measured in US credit hours."},
      @{q="Are the programmes fully online?";a="Yes, they are delivered online and designed around the schedules of working professionals."},
      @{q="Is there an in-person element?";a="There is an optional networking symposium in the UAE and optional campus immersion, available at an additional cost." } )
  }
  euclea = @{
    key="euclea"; slug="euclea-business-school"; name="Euclea Business School"; short="Euclea"; country="France"
    logo="euclea.svg"; degree="European degree"
    tagline="French management education with campuses across France and a branch in the UAE."
    h1="Euclea Business School: online MBA, MSc and PG Diplomas"
    desc="Online MBA with ten specialisations, MSc in Computing and Postgraduate Diplomas from Eucléa Business School, a member of Collège de Paris."
    about=@(
      "Eucléa is a member of the Collège de Paris and is recognised by the French Ministry of Higher Education. It has campuses in Châteauroux, Strasbourg, Metz, Mulhouse and Reims, and a branch in the UAE.",
      "Specialising in management studies, Eucléa blends academic excellence with practical industry skills. BIGNxt offers its MBA, MSc in Computing and two Postgraduate Diplomas online."
    )
    stats=@( @{k="10";v="MBA specialisations to choose from"}, @{k="5";v="MSc in Computing specialisations"}, @{k="9 months";v="for the Postgraduate Diplomas"} )
    recog=@(
      @{h="Collège de Paris";d="Eucléa is a member institution of the Collège de Paris."},
      @{h="French Ministry of Higher Education";d="Recognised by the French Ministry of Higher Education."},
      @{h="WES Canada and UK ENIC";d="Qualifications recognised by World Education Services Canada and UK ENIC for international comparison."} )
    memb=""
    faq=@(
      @{q="Is admission currently open?";a="Admission is currently closed for Eucléa programmes. Register your interest and an advisor will contact you when the next intake opens."},
      @{q="What can I specialise in?";a="The MBA offers ten specialisations and the MSc in Computing offers five."},
      @{q="Are the programmes online?";a="Yes. They are delivered online for working professionals." } )
  }
}

# ---------------------------------------------------------------- shared eligibility blocks
$gemElig = @(
  @{h="Bachelor's degree";d="A bachelor's degree (or equivalent) in any discipline from a recognised university."},
  @{h="Academic record";d="A strong academic record and a demonstrated interest in management, technology or a related field."},
  @{h="Work experience";d="Relevant work experience is preferred but not mandatory for admission."},
  @{h="English";d="Proficiency in English. IELTS, TOEFL or an equivalent may be requested from non-native speakers."} )

$eugMasterElig = @(
  @{h="Valid passport";d="A clear copy of the bio page of your passport."},
  @{h="Academic qualification";d="A bachelor's degree in any discipline, or a completed Level 6 qualification (minimum 180 ECTS) from a recognised institution."},
  @{h="English";d="All programmes are taught in English. A certificate (minimum IELTS 6.0 or equivalent) is only needed if your prior education or work was not in English."},
  @{h="Statement of purpose";d="A short motivational letter (200 to 300 words) on your background, goals and why you want this programme."} )

$aiuElig = @(
  @{h="Academic qualification";d="A bachelor's degree from an accredited post-secondary institution. International applicants need a degree recognised as equivalent to a US bachelor's degree."},
  @{h="Admission decision";d="Based on your academic credentials, any applicable test scores and an admissions interview."},
  @{h="English";d="Fluent English is required. Non-native speakers need a composite IELTS score of 6 or a TOEFL score of at least 60 out of 120."},
  @{h="Transcript evaluation";d="Foreign transcripts can be evaluated by any member agency of the National Association of Credential Evaluation Services (NACES)."} )

$eucleaElig = @(
  @{h="Bachelor's degree";d="A bachelor's degree with at least three years of study after higher secondary school (10+2) or its equivalent."},
  @{h="Work experience";d="At least three years of full-time work experience, at officer or executive level or higher, as a professional or as an entrepreneur."},
  @{h="Not counted";d="Part-time work, clerical (non-officer, non-executive) roles and apprenticeships do not count as eligible experience."},
  @{h="Final decision";d="Admission follows the criteria and process approved by the Eucléa admissions committee."} )

# ---------------------------------------------------------------- programmes
$Progs = @(

@{ slug="master-of-global-business-administration"; uni="gem"; level="mba"; fields=@("business")
   title="Master of Global Business Administration"; short="Global MBA"
   h1="Online Master of Global Business Administration"
   credential="Master of Global Business Administration"
   duration="12 months"; iso="P12M"; credits="90 ECTS"; delivery="100% online"; status="open"
   tagline="Lead across borders with a European master's from a triple-accredited school."
   desc="Online Master of Global Business Administration from GEM Alpine Business School. 12 months, 90 ECTS, European degree, AMBA, EQUIS and AACSB accredited school."
   summary="A 12-month online master's for professionals heading into international leadership roles. You build depth in strategy, finance, marketing and HR, then apply it in a real-world capstone."
   highlights=@("European degree, 90 ECTS","Triple-accredited school: AMBA, EQUIS, AACSB","Real-world capstone project / dissertation","Study online around a full-time job")
   audience=@("Managers and team leaders moving into international or cross-cultural roles","Professionals who want a respected European credential in 12 months","Founders and consultants who want a structured grounding in global business")
   curriculum=@( @{h="12 modules and a capstone"; cols=$true; items=@("Professional Practice","Research Methods","Organizational Behavior and Global Management","Marketing in Global Contexts","Strategic Planning","Global Corporate Communications and Stakeholder Engagement","International Negotiations","Legal Environment in International Business","Finance for Global Strategic Managers","Human Resource Management in Multinational Environments","Leadership and Strategic Management in a Globalized World","Capstone Project / Dissertation in Global Business Administration")} )
   specs=@(); eligibility=$gemElig }

@{ slug="master-of-artificial-intelligence-and-applied-data-science"; uni="gem"; level="masters"; fields=@("ai-data")
   title="Master of Artificial Intelligence and Applied Data Science"; short="AI & Applied Data Science"
   h1="Online Master of Artificial Intelligence and Applied Data Science"
   credential="Master of Artificial Intelligence and Applied Data Science"
   duration="12 months"; iso="P12M"; credits="90 ECTS"; delivery="100% online"; status="open"
   tagline="Learn to build and govern AI, from Python to responsible deployment."
   desc="Online Master of Artificial Intelligence and Applied Data Science from GEM Alpine Business School. 12 months, 90 ECTS, Python, machine learning, responsible AI."
   summary="A practical master's that opens AI and data science to curious professionals. You cover programming, machine learning, big data and responsible AI, then finish with a real-world capstone."
   highlights=@("European degree, 90 ECTS","Python, machine learning and deep learning","Responsible AI, governance and cybersecurity","Capstone project in AI and data science")
   audience=@("Professionals in any field who want to work with AI and data","Analysts and managers who need to lead AI projects","Career changers moving toward data and AI roles")
   curriculum=@( @{h="14 modules and a capstone"; cols=$true; items=@("Professional Practice","Research Methods","Python Programming","Applied Artificial Intelligence","Machine Learning and Deep Learning Techniques","Data Analysis and Visualization","Managerial Finance","Responsible AI: Ethics, Legal and Societal Risks","Statistics","AI for Business Strategy and Productivity","Data Governance and Cybersecurity for AI Systems","Data Mining and Predictive Analytics","Big Data and Cloud-based AI Systems","Capstone Project in Artificial Intelligence and Data Science")} )
   specs=@(); eligibility=$gemElig }

@{ slug="master-of-fintech-and-digital-finance"; uni="gem"; level="masters"; fields=@("fintech")
   title="Master of FinTech and Digital Finance"; short="FinTech & Digital Finance"
   h1="Online Master of FinTech and Digital Finance"
   credential="Master of FinTech and Digital Finance"
   duration="12 months"; iso="P12M"; credits="90 ECTS"; delivery="100% online"; status="open"
   tagline="Specialise where finance meets technology."
   desc="Online Master of FinTech and Digital Finance from GEM Alpine Business School. 12 months, 90 ECTS, blockchain, AI in finance, digital banking and RegTech."
   summary="An advanced master's for professionals who want to specialise at the intersection of finance and technology, covering blockchain, AI, digital banking and regulatory technology."
   highlights=@("European degree, 90 ECTS","Blockchain, AI and digital banking","Regulatory technology and compliance innovation","Capstone project in FinTech")
   audience=@("Banking, payments and financial-services professionals","Finance managers moving into digital transformation","Technologists who want to understand financial systems")
   curriculum=@( @{h="12 modules and a capstone"; cols=$true; items=@("Professional Practice","Research Methods","Finance for Global Strategic Managers","Leadership and Strategic Management in a Globalized World","Digital Finance Technologies and Infrastructure","Blockchain and Cryptocurrencies in Financial Services","Predictive Analytics and AI in Financial Decision Making","International Negotiations","Legal Environment in International Business","Regulatory Technology and Compliance Innovation","Digital Banking, Payments and Platform-based Finance","Capstone Project / Dissertation in FinTech and Digital Finance")} )
   specs=@(); eligibility=$gemElig }

@{ slug="mba-executive-management"; uni="rru"; level="mba"; fields=@("business")
   title="Master of Business Administration in Executive Management"; short="MBA in Executive Management"
   h1="Canadian MBA in Executive Management"
   credential="Master of Business Administration in Executive Management"
   duration="12 months"; iso="P12M"; credits="51 Canadian credits"; delivery="Hybrid"; status="open"
   tagline="A Canadian MBA for mid- to senior-level professionals, with seven areas of focus."
   desc="Canadian MBA in Executive Management from Royal Roads University. One year, seven areas of focus including digital transformation and AI, finance and project management."
   summary="A one-year Canadian MBA for experienced professionals. You build strategic, financial and operational leadership across five blocks, then specialise in one of seven areas of focus."
   highlights=@("Canadian master's degree","Seven areas of focus","Professional Certificate in agentic AI","Capstone: advanced strategic integrative practice")
   audience=@("Mid- to senior-level professionals with seven or more years of experience","Managers preparing for executive roles","Leaders who want to specialise in digital, finance, projects or supply chain")
   curriculum=@(
     @{h="Block 1: Strategic Leadership"; items=@("Strategy","Leadership","Organizational Behaviour")},
     @{h="Block 2: Financial Acumen"; items=@("Accounting","Corporate Finance","Managerial Economics")},
     @{h="Block 3: Market Dynamics and Operational Excellence"; items=@("Marketing","Operations Management","Environment of Management")},
     @{h="Block 4: Responsible Management"; items=@("Ethics, Law and Governance","Change Management","Sustainability")},
     @{h="Block 5: Area of Focus and Capstone"; items=@("Foundation module","Four electives in your area of focus","Capstone Project: Advanced Strategic Integrative Practice")} )
   specs=@(
     @{h="International Business and Innovation"; d="Environment of management, European Union business environment, innovation management."},
     @{h="Project Management"; d="Project planning and scheduling, managing complex projects."},
     @{h="Hospitality and Tourism Management"; d="Sustainable tourism, hospitality trends, strategic planning for tourism."},
     @{h="Financial Management"; d="Corporate and international finance, finance theory and investments, derivatives and risk."},
     @{h="Digital Transformation and AI"; d="Applied statistics, data and database systems, programming, AI ethics and governance."},
     @{h="Digital Marketing"; d="Strategic digital communication, social media marketing, SEM and pay-per-click."},
     @{h="Logistics and Supply Chain Management"; d="Logistics management, international operations, supply-chain strategy and optimisation."} )
   eligibility=@(
     @{h="Standard admission";d="A bachelor's degree with at least second-class honours (or equivalent), GPA 3.0 or above, and at least seven years of full-time work experience in progressively responsible leadership roles."},
     @{h="Flexible admission";d="Your mix of work experience, education and professional development is assessed. You must show you can handle a demanding master's-level programme and have significant business experience."},
     @{h="No GMAT or GRE";d="Work and life experience are considered. A GMAT or GRE score is not required."},
     @{h="Official transcripts";d="Academic records from all previous undergraduate and graduate institutions."} ) }

@{ slug="ms-data-science-ai"; uni="eug"; level="masters"; fields=@("ai-data")
   title="MS Data Science & AI"; short="MS Data Science & AI"
   h1="Online MS in Data Science and AI"
   credential="Master of Science in Data Science and Artificial Intelligence"
   duration="12 months"; iso="P12M"; credits="90 ECTS"; delivery="100% online"; status="open"
   tagline="Turn data into business impact with 12+ hands-on projects."
   desc="Online MS in Data Science and AI from the European Global Institute of Innovation & Technology. 12 months, 90 ECTS, machine learning, NLP, computer vision and big data."
   summary="A project-led master's across statistics, Python, machine learning, NLP, computer vision and big data. You complete 12+ mini-projects, a consulting project and a master's thesis."
   highlights=@("European master's, 90 ECTS, EQF Level 7","12+ mini-projects and a consulting project","Professional Certificate in agentic AI","Taught by faculty and industry mentors")
   audience=@("Analysts and engineers who want formal data science credentials","Professionals in healthcare, finance, retail or marketing who work with data","Graduates building a data-driven career")
   curriculum=@( @{h="Core courses: a holistic management perspective"; cols=$true; items=@("Statistics for Data Science","Mathematics for Data Science","Python Programming for Analytics","Data Visualization and Storytelling with Tableau","Computer Vision and Image Recognition","Convolutional and Recurrent Neural Networks","Machine Learning Methods Using Python","Artificial Intelligence and Machine Learning","Natural Language Processing","Big Data and NoSQL","Data Warehousing and Management","Research Methods","Capstone Consulting Project")} )
   specs=@(); eligibility=$eugMasterElig }

@{ slug="doctor-of-business-administration-dba"; uni="eug"; level="doctorate"; fields=@("business")
   title="Doctor of Business Administration (DBA)"; short="DBA (EU Global)"
   h1="Online Doctor of Business Administration (DBA)"
   credential="Doctor of Business Administration"
   duration="3 years"; iso="P3Y"; credits="Level 8 (EQF)"; delivery="100% online"; status="open"
   tagline="A Level 8 doctorate for senior leaders who want to create impact through research."
   desc="Online Doctor of Business Administration (DBA) from EU Global. Three years, Level 8 doctorate, practice-based research and a dedicated supervisor."
   summary="A three-year, practice-based doctorate for senior professionals. You study research methods, identify a real business problem, and produce publishable research under a dedicated supervisor."
   highlights=@("Level 8 doctoral qualification","100% online with flexible learning","Practice-based research approach","Dedicated research supervisor and publication support")
   audience=@("Senior professionals and executives aiming for C-suite or board roles","Consultants who want to build niche, research-backed expertise","Academics moving into business research")
   curriculum=@(
     @{h="Stage 1, Milestone 1: Professional reflection and its application to practice"; items=@("DOC 101: Strategic Leadership and Innovation for Sustainable Development","DOC 102: Professional Review and Translating into Research","RES 101: Research Objectives, Proposal Writing and Ethics")},
     @{h="Stage 2, Milestone 2: Research proposal and defence"; items=@("DOC 103: Literature Review for Doctoral Studies","DOC 104: Advanced Research Methodologies","RES 102: Academic Publications")},
     @{h="Stage 3, Milestone 3: Dissertation submission and defence"; items=@("DOC 105: Data Collection","DOC 106: Data Analysis and Interpretation","DOC 107: Discussion, Conclusions and Recommendations","DOC 108: Writing and Structuring the Dissertation","RES 103: Dissertation Submission and Viva Preparation")} )
   specs=@(
     @{h="Management and Strategic Leadership"; d="Leadership, strategy and organisational transformation."},
     @{h="Healthcare Management"; d="Healthcare systems, policy and leadership."},
     @{h="Technology Management and Digital Transformation"; d="How technology reshapes business models and competitive advantage."},
     @{h="Marketing"; d="Consumer behaviour, brand strategy and global marketing."},
     @{h="Finance"; d="Financial systems, risk and investment strategy."},
     @{h="Operations Management"; d="Process, productivity and supply-chain optimisation."},
     @{h="Human Resources"; d="Talent strategy, leadership development and organisational behaviour."},
     @{h="Data Science and Business Analytics"; d="Analytics and AI-driven decision-making."},
     @{h="Entrepreneurship and Innovation"; d="New-venture creation and business-model innovation."} )
   eligibility=@(
     @{h="Academic qualification";d="A Level 7 master's degree (or equivalent) from a recognised institution in the field of your doctoral study. Exceptionally, a first-class Level 6 honours degree combined with at least five years of managerial experience in the field."},
     @{h="Admission interview";d="All candidates complete an interview covering critical thinking, leadership potential, strategic decision-making, and how the DBA fits your professional goals."},
     @{h="English";d="Prior study or work in English within the last two years, or IELTS 6.5 (or equivalent). Native English speakers are exempt."} ) }

@{ slug="master-of-business-administration-mba"; uni="eug"; level="mba"; fields=@("business")
   title="Master of Business Administration (MBA)"; short="MBA (EU Global)"
   h1="Online Master of Business Administration (MBA)"
   credential="Master of Business Administration"
   duration="12 months"; iso="P12M"; credits="90 ECTS"; delivery="100% online"; status="open"
   tagline="A comprehensive 12-month MBA with a capstone consulting project."
   desc="Online MBA from the European Global Institute of Innovation & Technology. 12 months, 90 ECTS, EQF Level 7, capstone consulting project."
   summary="A comprehensive MBA across strategy, finance, marketing, operations and leadership. Three progressive phases build foundations, cross-disciplinary expertise, then research and a capstone consulting project."
   highlights=@("90 ECTS, EQF Level 7 master's","Cross-disciplinary business curriculum","Innovation and research focus","Capstone consulting project (master's thesis)")
   audience=@("Working professionals who want a well-rounded MBA in 12 months","People from non-business backgrounds moving into management","Managers who want to apply learning through real case studies")
   curriculum=@(
     @{h="Semester 1: Core business foundations"; cols=$true; items=@("Management and Organisational Dynamics","Managing Financial Resources and Performance","Strategic and Digital Marketing","Project and Operations Management","Financial Markets and Valuation","Strategic Decision-Making","Economics for Decision-Making","Ethical Leadership and Governance","Corporate Sustainability and Leadership","Business Communication for Competitive Advantage")},
     @{h="Semester 2: Cross-disciplinary business modules"; items=@("Strategic Digital Marketing and Analytics","Emerging Technologies for Business","International Business Strategy","Corporate Sustainability and ESG Management","Advanced Corporate Finance and Investment Analysis")},
     @{h="Semester 3: Research, innovation and thesis"; items=@("Innovation Management and Design Thinking","Data-Driven Research and Analytical Insights","Capstone Consulting Project (master's thesis)")} )
   specs=@()
   eligibility=@(
     @{h="Academic qualification";d="A bachelor's degree or Level 6 equivalent (minimum 180 ECTS)."},
     @{h="Work-experience route";d="Five or more years of relevant professional experience can be considered through recognition of prior learning, without a bachelor's degree."},
     @{h="English";d="IELTS 6.0 or equivalent, waived for applicants educated in English."},
     @{h="Statement of purpose";d="500 to 600 words on your professional background, goals and motivation."},
     @{h="Documents";d="Passport bio page and a passport-size photograph."},
     @{h="Technology";d="Internet access and a device capable of online learning."} ) }

@{ slug="mba-in-health-economics-healthcare-management"; uni="eug"; level="mba"; fields=@("healthcare","business")
   title="MBA in Health Economics & Healthcare Management"; short="MBA in Health Economics"
   h1="Online MBA in Health Economics and Healthcare Management"
   credential="Master of Business Administration in Health Economics and Healthcare Management"
   duration="12 months"; iso="P12M"; credits="90 ECTS"; delivery="100% online"; status="open"
   tagline="Lead healthcare systems with an MBA built around health economics."
   desc="Online MBA in Health Economics and Healthcare Management from EU Global. 12 months, 90 ECTS, with AI and digitalisation in healthcare."
   summary="A specialised MBA at the intersection of healthcare, economics and leadership. Core business modules are followed by a healthcare pathway covering economics, policy, quality improvement and digital health."
   highlights=@("90 ECTS master's, 12 months","Healthcare pathway modules","Big data, AI and ML in healthcare","Professional Certificate in agentic AI")
   audience=@("Clinicians and hospital managers moving into leadership","Professionals in healthcare consulting, insurance and policy","Leaders in international health organisations")
   curriculum=@(
     @{h="Core courses: a holistic management perspective"; cols=$true; items=@("Induction and study skills","Management and Organisational Dynamics","Managing Financial Resources and Performance","Strategic and Digital Marketing","Project and Operations Management","Financial Markets and Valuation","Strategic Decision-Making: Dealing with Business Complexity","Economics for Decision-Making","Ethical Leadership and Governance","Corporate Sustainability and Leadership","Business Communication for Competitive Advantage")},
     @{h="Healthcare pathway modules"; items=@("Health Economic and Business Decision Techniques","Strategic Healthcare Management and Policies","Leading Change and Quality Improvement in Healthcare","Big Data, AI and ML in Healthcare","Digitalisation in Healthcare")},
     @{h="Research and innovation modules"; items=@("Innovation Management and Design Thinking for Entrepreneurs","Data-Driven Research and Analytical Insights","Capstone Consulting Project")} )
   specs=@(); eligibility=$eugMasterElig }

@{ slug="mba-in-international-business"; uni="aiu"; level="mba"; fields=@("business")
   title="MBA in International Business"; short="MBA in International Business"
   h1="Online American MBA in International Business"
   credential="Master of Business Administration in International Business"
   duration="18 months"; iso="P18M"; credits="41 US credits"; delivery="100% online"; status="open"
   tagline="An American MBA to lead on a global scale."
   desc="Online American MBA in International Business from American Imperial University, Florida. 18 months, 41 US credit hours, designed for working professionals."
   summary="An 18-month American MBA built on 41 US credit hours. Core modules in global strategy, marketing, finance and leadership are completed with a dissertation and three electives."
   highlights=@("American master's degree, 41 US credits","Professional Certificate in agentic AI","Networking symposium in the UAE (optional)","Campus immersion in the UAE (optional, additional cost)")
   audience=@("Professionals who want an American degree and global business skills","Managers preparing for international leadership","Entrepreneurs who want formal business training")
   curriculum=@(
     @{h="Core modules (32 credit hours)"; cols=$true; items=@("Dissertation","Managerial Economics","Business Intelligence and Analytics","Entrepreneurship for Startups","Human Resource Management","Business Management and Leadership","Managerial Finance","Global Business Operations","International Business and Global Strategies","Global Marketing Strategies")},
     @{h="Electives: choose three (9 credit hours)"; items=@("E-Business Operations","Innovation and Sustainability","Business Law","Managing across Cultures","Professional Practice")} )
   specs=@(); eligibility=$aiuElig }

@{ slug="ms-in-data-analytics"; uni="aiu"; level="masters"; fields=@("ai-data","computing")
   title="MS in Data Analytics"; short="MS in Data Analytics"
   h1="Online American MS in Data Analytics"
   credential="Master of Science in Data Analytics"
   duration="18 months"; iso="P18M"; credits="41 US credits"; delivery="100% online"; status="open"
   tagline="In-demand analytics skills, with a project dissertation."
   desc="Online American MS in Data Analytics from American Imperial University, Florida. 18 months, 41 US credit hours, machine learning, deep learning and business intelligence."
   summary="An 18-month American master's covering programming, statistics, machine learning, business intelligence and financial analytics, with hands-on data mining, NLP and deep learning."
   highlights=@("American master's degree, 41 US credits","10+ modern tech tools","Capstone project with industry focus","Mentorship from technology leaders")
   audience=@("Graduates in quantitative fields who want advanced analytics skills","Analysts moving into machine learning and AI","Professionals in finance who work with data")
   curriculum=@( @{h="Modules (41 credit hours)"; cols=$true; items=@("Programming Concepts and Practice","Database and Analytics Programming","Probability and Statistics for Data Analytics","Business Process Optimisation","Fuzzy Logic and Fuzzy Systems","Modelling, Simulation and Optimisation","Machine Learning","Business Intelligence and Analytics","Data Mining and Text Analysis","Natural Language Processing","Financial Data Analytics","Neural Networks and Deep Learning","Project Dissertation")} )
   specs=@()
   eligibility=@(
     @{h="Academic qualification";d="A bachelor's degree in quantitative analysis, accounting, economics, finance or a similarly quantitative field from an accredited institution. International applicants need a degree recognised as equivalent to a US bachelor's degree."},
     @{h="Admission decision";d="Based on your academic credentials, any applicable test scores and an admissions interview."},
     @{h="English";d="Fluent English is required. Non-native speakers need a composite IELTS score of 6 or a TOEFL score of at least 60 out of 120."},
     @{h="Transcript evaluation";d="Foreign transcripts can be evaluated by any member agency of NACES."} ) }

@{ slug="dba-in-strategic-leadership"; uni="aiu"; level="doctorate"; fields=@("business")
   title="DBA in Strategic Leadership"; short="DBA in Strategic Leadership"
   h1="Online American DBA in Strategic Leadership"
   credential="Doctor of Business Administration in Strategic Leadership"
   duration="36 months"; iso="P36M"; credits="65 US credits"; delivery="100% online"; status="open"
   tagline="An American doctorate for experienced leaders, with a fast-track option."
   desc="Online American DBA in Strategic Leadership from American Imperial University, Florida. 36 months with a fast-track option, 65 US credit hours, seven specialisations."
   summary="A 36-month American doctorate (with a fast-track option) for experienced professionals. You build advanced decision-making, leadership and research skills, then complete a dissertation and defence."
   highlights=@("American doctorate, 65 US credits","Weekend classes","Research Buddy: personalised guidance to completion","AI for Research tools")
   audience=@("Executives and senior managers seeking a doctorate","Leaders in education, healthcare, media, logistics or finance","Professionals who want the Dr. title and a research-backed profile")
   curriculum=@(
     @{h="Year 1"; items=@("Introduction to Doctoral Studies","Research Design","Leadership, Ethics and Corporate Governance","Probability and Applications","Organizational Development")},
     @{h="Year 2"; items=@("Risk Management","Qualitative Research","Data Analytics for Decision Making","Strategies for Business Development")},
     @{h="Year 3"; items=@("Dissertation","Dissertation Defence")} )
   specs=@(
     @{h="Strategic Leadership"; d="Lead with vision, innovation and resilience."},
     @{h="Media and Journalism"; d="Lead newsrooms, digital platforms and media enterprises."},
     @{h="Digital Transformation"; d="Innovate systems and lead digital-first organisations."},
     @{h="Banking and Finance"; d="Global financial systems for banking, fintech and investment leaders."},
     @{h="Logistics and Supply Chain"; d="Design efficient, sustainable, tech-integrated supply chains."},
     @{h="Education Leadership"; d="Manage institutions, curriculum innovation and policy reform."},
     @{h="Healthcare and Hospital Management"; d="Lead hospitals and health systems with a focus on quality and outcomes."} )
   eligibility=@(
     @{h="Academic qualification";d="A master's degree in business, management or a related field from a recognised institution."},
     @{h="Professional experience";d="At least two years of leadership or managerial experience is preferred."},
     @{h="Official transcripts";d="Academic records from all previous undergraduate and graduate institutions."} ) }

@{ slug="postgraduate-diploma-in-management"; uni="euclea"; level="pgdiploma"; fields=@("business")
   title="Postgraduate Diploma in Management"; short="PG Diploma in Management"
   h1="Online Postgraduate Diploma in Management"
   credential="Postgraduate Diploma in Management"
   duration="9 months"; iso="P9M"; credits="60 ECTS"; delivery="100% online"; status="closed"
   tagline="A nine-month European diploma in strategic management."
   desc="Online Postgraduate Diploma in Management from Eucléa Business School. 9 months, 60 ECTS, strategic planning, marketing, finance and leadership."
   summary="A nine-month European postgraduate diploma that blends international business insight with hands-on projects, covering strategy, marketing, finance and strategic HR."
   highlights=@("60 ECTS, nine months","Professional Certificate in agentic AI","Aligned with European frameworks and RNCP certification","Optional networking symposium in the UAE")
   audience=@("Professionals who want management credentials without a full master's","Team leaders moving into strategic roles","Graduates with relevant industry experience")
   curriculum=@( @{h="Modules"; cols=$true; items=@("Organizational Behavior","Strategic Marketing","Strategic Planning","Corporate Communications","Research for Strategic Development","Finance for Strategic Managers","Strategic Human Resource Management","Personal Development for Leadership and Strategic Management")} )
   specs=@()
   eligibility=@(
     @{h="Bachelor's degree";d="A bachelor's degree (2:2 or above) in business or a related field."},
     @{h="English";d="English proficiency equivalent to IELTS 6.0 or higher."},
     @{h="Industry experience";d="Recognition of prior learning is available for candidates with at least three years of relevant industry experience."} ) }

@{ slug="postgraduate-diploma-in-strategic-leadership-responsible-management"; uni="euclea"; level="pgdiploma"; fields=@("business")
   title="Postgraduate Diploma in Strategic Leadership & Responsible Management"; short="PG Diploma in Strategic Leadership"
   h1="Online Postgraduate Diploma in Strategic Leadership and Responsible Management"
   credential="Postgraduate Diploma in Strategic Leadership and Responsible Management"
   duration="9 months"; iso="P9M"; credits="60 ECTS"; delivery="100% online"; status="closed"
   tagline="Lead with strategy, ethics and sustainability in nine months."
   desc="Online Postgraduate Diploma in Strategic Leadership and Responsible Management from Eucléa Business School. 9 months, 60 ECTS, ethics, sustainability and transformation."
   summary="A nine-month European postgraduate diploma that builds strategic, financial and ethical leadership, from organisational transformation to sustainable business practice."
   highlights=@("60 ECTS, nine months","Professional Certificate in agentic AI","Ethical leadership and sustainable practice","Aligned with European frameworks and RNCP certification")
   audience=@("Managers responsible for strategy, culture and change","Professionals who want a leadership credential with an ethics focus","Leaders working on sustainability and governance")
   curriculum=@( @{h="Modules"; cols=$true; items=@("Strategic Planning and Execution","Principles of Effective Leadership","Market Strategy and Brand Positioning","Operational Strategy and Efficiency","Managing Organisational Transformation","Business Financial Management","Financial Reporting and Analysis","Behavioural Dynamics in Organisations","Business Environment and Strategic Context","Economics for Decision Making","Ethical Leadership and Legal Frameworks","Sustainable Practices in Business")} )
   specs=@()
   eligibility=@(
     @{h="Bachelor's degree";d="A bachelor's degree (2:2 or above) in business or a related field."},
     @{h="English";d="English proficiency equivalent to IELTS 6.0 or higher."},
     @{h="Industry experience";d="Recognition of prior learning is available for candidates with at least three years of relevant industry experience."} ) }

@{ slug="msc-in-computing"; uni="euclea"; level="masters"; fields=@("computing","ai-data")
   title="MSc in Computing"; short="MSc in Computing"
   h1="Online MSc in Computing"
   credential="Master of Science in Computing"
   duration="12 months"; iso="P12M"; credits="90 ECTS"; delivery="100% online"; status="closed"
   tagline="Five specialisations, 10+ modern tools and an industry capstone."
   desc="Online European MSc in Computing from Eucléa Business School. 12 months, 90 ECTS, five specialisations including AI, data analytics, networking and software development."
   summary="A 12-month European MSc that mixes theory and practice with real projects. Choose one of five specialisations, from AI to application development, and finish with an industry-focused capstone."
   highlights=@("90 ECTS, 12 months","Five future-ready specialisations","Learn 10+ modern tech tools","Mentorship from technology leaders")
   audience=@("IT professionals seeking career advancement","Graduates who want to specialise in computing","Engineers and scientists moving into technology")
   curriculum=@(
     @{h="Core modules (74 ECTS)"; cols=$true; items=@("Managing Innovation and Change in Computing","System Development and User Experience","Implementing and Managing Cyber Security","Business Intelligence Systems","Independent Project","Design Thinking (AI)","AI Project Management","Machine Learning and Deep Learning","Ethical and Practical Considerations in AI","Capstone Project")} )
   specs=@(
     @{h="Artificial Intelligence (16 ECTS)"; d="Artificial Intelligence with Python; computer-based research methods with SPSS."},
     @{h="Data Analytics (16 ECTS)"; d="Big data and analytics with Excel and Power BI; computer-based research methods."},
     @{h="Networking (16 ECTS)"; d="Networking and infrastructure development; Internet of Things with Arduino and Raspberry Pi."},
     @{h="Application Development (16 ECTS)"; d="Mobile application development with Figma and Flutter; artificial intelligence with Python."},
     @{h="Software Development (16 ECTS)"; d="Software development practice."} )
   eligibility=$eucleaElig }

@{ slug="master-of-business-administration"; uni="euclea"; level="mba"; fields=@("business","healthcare")
   title="Master of Business Administration"; short="MBA (Eucléa, 10 specialisations)"
   h1="Online MBA with 10 specialisations"
   credential="Master of Business Administration"
   duration="12 months"; iso="P12M"; credits="90 ECTS / 180 UK credits"; delivery="100% online"; status="closed"
   tagline="Pick from ten specialisations, from digital marketing to healthcare management."
   desc="Online European MBA from Eucléa Business School with ten specialisations. 12 months, 90 ECTS, 180 UK credits, UK OTHM Level 7 Diploma."
   summary="A 12-month European MBA with a global outlook and ten specialisations. You combine core management modules with a specialist pathway and finish with a research capstone."
   highlights=@("90 ECTS / 180 UK credits","UK OTHM Level 7 Diploma","Ten specialisations","Professional Certificate in agentic AI")
   audience=@("Professionals who want an MBA tailored to their industry","Managers moving into a specialist area such as HR, IT or finance","Leaders in hospitality, events, healthcare or logistics")
   curriculum=@(
     @{h="Core modules"; items=@("Team and Project Management","Risk Management","International Marketing Strategy","Entrepreneurship, Business Plan, Project Costs and Budget Management","Capstone (research)","Consumer Behaviour (not applicable to IT and Project Management)")},
     @{h="Electives (one per specialisation)"; items=@("International Business Environment","ERP Systems","Global Economics","Employee Relations (HR and Psychology only)","Performance Measurement (IT and Project Management only)")} )
   specs=@(
     @{h="International Business (25 ECTS)"; d="Business strategy; business ethics and CSR."},
     @{h="Digital Marketing (25 ECTS)"; d="Business strategy; global marketing and communication strategies."},
     @{h="HR and Organisational Psychology (25 ECTS)"; d="Human resource management; organisational behaviour."},
     @{h="IT Project Management (25 ECTS)"; d="IT service management, architecture management, project management in IT."},
     @{h="Banking and Insurance (25 ECTS)"; d="Investment management and insurance; FinTech."},
     @{h="Management Accounting and Finance (25 ECTS)"; d="International finance; financial principles for managers."},
     @{h="Healthcare Management (25 ECTS)"; d="Leading change in health and social care; health and social care strategy and policy."},
     @{h="Hospitality Management (25 ECTS)"; d="E-tourism and social media; international tourism policy and development."},
     @{h="Events Management (25 ECTS)"; d="Events finance and tendering; the event industry."},
     @{h="Logistics and Supply Chain Management (25 ECTS)"; d="International logistics; supply-chain and logistics strategy."} )
   eligibility=$eucleaElig }
)

# ---------------------------------------------------------------- shared programme FAQ (appended to every programme page)
$ProgFaqCommon = @(
  @{q="How do I apply?";a="Send an enquiry or start your application on this page. An admissions advisor will confirm your documents, arrange a short interview if needed, issue an offer letter, and help you complete enrolment."},
  @{q="Are scholarships available?";a="Yes. There are scholarship routes for mature entry, prior qualifications, selected African countries, academic merit and alumni. Scholarships cannot be combined. See the scholarships page for details."},
  @{q="Can I pay in instalments?";a="Instalment plans are available. Ask your advisor for the current fee schedule and payment options for this programme."} )

# ---------------------------------------------------------------- home FAQ
$HomeFaq = @(
  @{q="Are BIGNxt degrees recognised?";a="Every programme is awarded by one of our five partner universities and sits at a stated level on a recognised framework, for example EQF Level 7 for European master's degrees. Each programme page names the awarding institution and credit framework. Ask your advisor about recognition for your country or employer before you apply."},
  @{q="Can I study while working full time?";a="Yes. Programmes are built for working professionals with flexible online delivery, so you can study evenings and weekends."},
  @{q="How long do the programmes take?";a="Postgraduate diplomas take 9 months, most master's and MBA programmes take 12 to 18 months, and doctorates take 3 years."},
  @{q="Do I need a bachelor's degree?";a="Most master's programmes require a bachelor's degree. Some programmes accept senior professionals through recognition of prior learning or flexible admission. Check the eligibility section on each programme page."},
  @{q="How much do the programmes cost?";a="Fees vary by programme and by scholarship eligibility. Speak to an admissions advisor for the current fee schedule and instalment options."},
  @{q="Is there a bachelor's programme?";a="Bachelor's degrees are offered through BIG Academy. Visit the BIG Academy website for undergraduate options."} )

# ---------------------------------------------------------------- scholarships
$Scholarships = @(
  @{h="Mature entry"; short="15+ years of experience for MBA and MSc, or CXO level or 20+ years for the DBA."; items=@("MBA and MSc: relevant corporate work experience of 15 years or more.","DBA: currently at CXO level, or relevant corporate experience of 20 years or more.","Proof of work experience is submitted for evaluation.")},
  @{h="Qualification-based entry"; short="Already hold a master's, DBA or PhD."; items=@("MBA and MSc: you have already completed a master's or an equivalent postgraduate degree. Submit a scanned copy of your certificate.","DBA: you have already completed a DBA or a PhD. Submit a scanned copy of your certificate.")},
  @{h="Special bursary"; short="Applicants from selected African countries."; items=@("For applicants from, or natives of, Zambia, Rwanda, Nigeria, Kenya, Zimbabwe, Benin, Togo, Uganda, Tanzania and Ivory Coast.","Proof of nativity or residence is submitted for evaluation.")},
  @{h="Merit scholarship"; short="Strong academic results in your last qualification."; items=@("80% or above for the last qualification, or","CGPA of 3.2 out of 4.0 or above, or","CGPA of 8.0 out of 10.0 or above.","Submit your transcripts for verification.")},
  @{h="Alumni scholarship"; short="Alumni of Eucléa and member institutions of Collège de Paris."; items=@("Alumni of any member institution of the Collège de Paris, including Eucléa, are eligible.","Submit a copy of your degree certificate for verification.")}
)
$ScholarshipTerms = @(
  @{h="Scholarships cannot be combined"; d="If you qualify under more than one category, you may apply through one category only, and the maximum individual scholarship applies."},
  @{h="Authority and validity"; d="The right to offer or refuse a scholarship rests with the Academic Committee, and the Dean's decision is final. The scheme is for a limited duration and limited numbers and may be withdrawn."} )

# ---------------------------------------------------------------- success stories
$Stories = @(
  @{ name="Samer Al-Omari"; prog="MBA"; initials="SA"; blurb="After 37 years in the industry, Samer fulfilled his lifelong goal of earning an MBA." },
  @{ name="Innocent Kwame Kpornu"; prog="MBA, Eucléa alumnus"; initials="IK"; blurb="A proud Eucléa alumnus, Innocent shares his journey, his experience and the lasting impact of his studies." },
  @{ name="Ahmad Salman"; prog="MSc in Artificial Intelligence, Eucléa"; initials="AS"; blurb="Ahmad transformed his career with an MSc in Artificial Intelligence from Eucléa." }
)

# ---------------------------------------------------------------- offices
$Offices = @(
  @{ city="Sharjah, UAE"; role="Admissions and outreach"; addr="Block B, B22-048, Sharjah Research Technology and Innovation Park, Free Zone Authority, Sharjah"; tel="+971 5045 26635" },
  @{ city="Riyadh, Saudi Arabia"; role="Regional admissions office"; addr="Saudi Building No. 7634, King Saud Road, As Sulimaniyah, Riyadh"; tel="+966 5660 49140" },
  @{ city="Jeddah, Saudi Arabia"; role="Regional admissions office"; addr="Future Business Tower, Amana Road, Baghdadiyah, Jeddah"; tel="+966 56625 4066" },
  @{ city="Kuwait"; role="Regional office"; addr="Office 2, Floor 2, First Mall, Block 2, Salem Al Mubarak Street, Salmiya (above Al Nassar Hypermarket)"; tel="+965 9972 1526" },
  @{ city="Muscat, Oman"; role="Regional office"; addr="Bausher, near Al Ameen Mosque, Complex 225, Building 1, Road 5508, Muscat 113"; tel="+968 7605 1102" },
  @{ city="London, United Kingdom"; role="Registered office"; addr="128 City Road, London EC1V 2NX"; tel="+44 7401 145264" }
)

# ---------------------------------------------------------------- insights (articles)
$Posts = @(
  @{ slug="how-to-choose-an-online-mba"; art="navy"; tag="MBA"; date="2026-12-03"; read="5 min read"
     title="How to choose an online MBA that fits your career"
     desc="Five questions to ask before you pick an online MBA: awarding institution, credit framework, workload, specialisation and capstone."
     intro="An online MBA can fit around a full-time job, but not every online MBA is the same. These five checks will help you compare programmes fairly."
     sections=@(
       @{h="1. Who awards the degree?"; p=@("The name on your certificate matters more than the platform you study on. Check which university awards the degree, where it is based, and what accreditations or authorisations it holds. On every BIGNxt programme page the awarding institution is stated up front.")},
       @{h="2. Which credit framework does it use?"; p=@("European programmes use ECTS and sit on the European Qualifications Framework. For example, a 90 ECTS master's is EQF Level 7. American degrees use US credit hours: our MBA in International Business is 41 US credits. Canadian programmes use their own credit system. Knowing the framework helps employers and other universities understand your degree.")},
       @{h="3. How long, and how heavy, is the workload?"; p=@("Our MBA-level options run from 12 to 18 months. Ask how many hours a week to expect, whether classes are live or self-paced, and how assessment works. A 12-month programme is faster but needs a steadier weekly commitment than an 18-month one.")},
       @{h="4. Can you specialise?"; p=@("A general MBA builds breadth. If you already know your direction, look for a programme with specialisations. Eucléa's MBA offers ten, from digital marketing to logistics, and the Royal Roads MBA in Executive Management offers seven areas of focus.")},
       @{h="5. How does it finish?"; p=@("The best programmes end with applied work. Most BIGNxt MBAs finish with a capstone or dissertation in which you solve a real business problem, often one from your own organisation.")}
     )
     closing="Not sure which MBA suits you? Browse every MBA on our programmes page or speak to an admissions advisor." ; link="/programmes/?level=mba"; linkText="See all MBA programmes" },

  @{ slug="dba-or-phd-for-executives"; art="red"; tag="DBA"; date="2026-12-03"; read="4 min read"
     title="DBA or PhD? What working executives should know"
     desc="The difference between a Doctor of Business Administration and a PhD, and how to choose between the EU Global and AIU online DBA programmes."
     intro="Both a DBA and a PhD are doctorates. The difference is the problem you want to solve and the career you want afterwards."
     sections=@(
       @{h="What a DBA is for"; p=@("A DBA is a practice-based doctorate. You identify a real business problem, apply rigorous research methods to it, and produce findings that organisations can use. It suits experienced professionals who want to deepen their expertise without leaving their career.")},
       @{h="How a PhD differs"; p=@("A PhD is aimed at building new theory and usually prepares you for an academic research career. The study is typically more theoretical and often full time.")},
       @{h="Two online DBA routes at BIGNxt"; p=@("The EU Global DBA is a three-year, Level 8 doctorate on the European framework. It is practice-based, with a dedicated research supervisor and nine areas of focus. The AIU DBA in Strategic Leadership is a 36-month American doctorate of 65 US credits, with a fast-track option, weekend classes and seven specialisations.")},
       @{h="Who should apply"; p=@("Senior professionals, executives, consultants and entrepreneurs who want research-backed credibility. Entry normally requires a master's degree and significant managerial experience, and the EU Global DBA includes an admission interview.")}
     )
     closing="If you are weighing a doctorate, compare both DBA programmes side by side and talk to an advisor about scholarships for senior leaders." ; link="/programmes/?level=doctorate"; linkText="See DBA programmes" },

  @{ slug="online-msc-data-science-ai-computing"; art="ink"; tag="AI & Data"; date="2026-12-03"; read="5 min read"
     title="Online master's in AI and data: which route suits you?"
     desc="Compare the online AI, data science and computing master's programmes available through BIGNxt: GEM, EU Global, AIU and Eucléa."
     intro="AI and data skills are now valuable in almost every sector. Here is how our online options differ, so you can match one to your background and goals."
     sections=@(
       @{h="Master of Artificial Intelligence and Applied Data Science (GEM)"; p=@("A 12-month, 90 ECTS European degree from a triple-accredited French business school. It is the most business-oriented option, with modules on AI for business strategy, responsible AI and data governance, plus Python, machine learning and a capstone.")},
       @{h="MS Data Science and AI (EU Global)"; p=@("A 12-month, 90 ECTS programme that is heavily project-based, with 12+ mini-projects, a consulting project and a thesis. It goes deep on statistics, mathematics, NLP, computer vision and big data.")},
       @{h="MS in Data Analytics (AIU)"; p=@("An 18-month American master's of 41 US credits. It leans on analytics and optimisation, with machine learning, business intelligence, financial data analytics and deep learning.")},
       @{h="MSc in Computing (Eucléa)"; p=@("A 12-month, 90 ECTS European MSc with five specialisations, including AI, data analytics, networking, application development and software development. Admission is currently closed, so register your interest for the next intake.")},
       @{h="How to choose"; p=@("If you want to lead AI projects in a business setting, start with the GEM programme. If you want the deepest hands-on data science practice, look at EU Global. If your background is quantitative and you prefer an American degree, consider AIU. If you want to specialise in a broader computing field, look at Eucléa.")}
     )
     closing="Browse all AI and data programmes, compare durations and credits, or ask an advisor to help you shortlist." ; link="/programmes/?field=ai-data"; linkText="See AI and data programmes" }
)

# ---------------------------------------------------------------- how it works
$Steps = @(
  @{h="Choose your programme"; d="Compare programmes by level, field and duration, or ask an advisor to shortlist for you."},
  @{h="Apply with your documents"; d="Share your CV, transcripts and a short statement. We check eligibility and any scholarship route."},
  @{h="Receive your offer"; d="After a brief interview and document verification, you receive your offer letter."},
  @{h="Start studying online"; d="Pay your fees or choose an instalment plan, then log in to the learning platform and begin."}
)

# ---------------------------------------------------------------- why BIGNxt
$Why = @(
  @{ic="clock"; h="Built around your job"; d="Flexible online delivery, so you can study evenings and weekends without pressing pause on your career."},
  @{ic="globe"; h="Degrees from five universities"; d="European, Canadian and American qualifications from our partner universities, with the credit framework shown on every page."},
  @{ic="target"; h="Applied, not just academic"; d="Capstones, consulting projects and case studies that tackle real business problems."},
  @{ic="users"; h="Guided from start to finish"; d="Admissions advisors before you apply and a designated course coordinator while you study."}
)
