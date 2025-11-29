final Map<String, Map<String, String>> subsidyData = {

  "Delhi": {
    "New Delhi": "₹12,000 per kW (Max ₹24,000)",
    "South Delhi": "₹11,500 per kW (Max ₹23,000)",
    "North Delhi": "₹11,000 per kW (Max ₹22,000)",
    "East Delhi": "₹10,500 per kW (Max ₹21,000)",
    "West Delhi": "₹10,500 per kW (Max ₹21,000)",
    "Central Delhi": "₹12,500 per kW (Max ₹25,000)",
  },
  "Uttar Pradesh": {
    "Lucknow": "₹10,000 per kW (Max ₹20,000)",
    "Kanpur": "₹12,000 per kW (Max ₹25,000)",
    "Varanasi": "₹15,000 per kW (Max ₹30,000)",
    "Agra": "₹11,000 per kW (Max ₹22,000)",
    "Noida": "₹13,000 per kW (Max ₹26,000)",
    "Ghaziabad": "₹12,500 per kW (Max ₹25,000)",
    "Prayagraj": "₹11,500 per kW (Max ₹23,000)",
  },

  "Bihar": {
    "Patna": "₹8,000 per kW (Max ₹18,000)",
    "Gaya": "₹9,000 per kW (Max ₹20,000)",
    "Bhagalpur": "₹11,000 per kW (Max ₹22,000)",
    "Muzaffarpur": "₹9,500 per kW (Max ₹19,000)",
    "Darbhanga": "₹10,000 per kW (Max ₹20,000)",
    "Purnia": "₹9,800 per kW (Max ₹19,600)",
  },
  "Karnataka": {
    "Bengaluru": "₹13,000 per kW (Max ₹26,000)",
    "Mysuru": "₹12,000 per kW (Max ₹24,000)",
    "Mangalore": "₹11,500 per kW (Max ₹23,000)",
    "Hubli": "₹10,800 per kW (Max ₹21,600)",
    "Belagavi": "₹11,200 per kW (Max ₹22,400)",
  },
  "Punjab": {
    "Ludhiana": "₹12,000 per kW (Max ₹24,000)",
    "Amritsar": "₹13,000 per kW (Max ₹26,000)",
    "Jalandhar": "₹12,200 per kW (Max ₹24,400)",
    "Patiala": "₹11,800 per kW (Max ₹23,600)",
  },
  "Andhra Pradesh": {
    "Visakhapatnam": "₹12,000 per kW (Max ₹24,000)",
    "Vijayawada": "₹11,000 per kW (Max ₹22,000)",
    "Guntur": "₹10,500 per kW (Max ₹21,000)",
    "Nellore": "₹10,000 per kW (Max ₹20,000)",
    "Tirupati": "₹12,500 per kW (Max ₹25,000)",
    "Kakinada": "₹11,500 per kW (Max ₹23,000)",
  },

  "Arunachal Pradesh": {
    "Itanagar": "₹14,000 per kW (Max ₹28,000)",
    "Tawang": "₹13,000 per kW (Max ₹26,000)",
    "Ziro": "₹12,500 per kW (Max ₹25,000)",
    "Pasighat": "₹11,500 per kW (Max ₹23,000)",
  },

  "Assam": {
    "Guwahati": "₹10,000 per kW (Max ₹20,000)",
    "Silchar": "₹9,500 per kW (Max ₹19,000)",
    "Dibrugarh": "₹9,800 per kW (Max ₹19,600)",
    "Jorhat": "₹10,200 per kW (Max ₹20,400)",
    "Tezpur": "₹9,700 per kW (Max ₹19,400)",
    "Nagaon": "₹9,900 per kW (Max ₹19,800)",
  },



  "Chhattisgarh": {
    "Raipur": "₹10,000 per kW (Max ₹20,000)",
    "Bilaspur": "₹9,000 per kW (Max ₹18,000)",
    "Korba": "₹9,500 per kW (Max ₹19,000)",
    "Durg": "₹10,200 per kW (Max ₹20,400)",
    "Rajnandgaon": "₹9,400 per kW (Max ₹18,800)",
  },

  "Goa": {
    "Panaji": "₹12,000 per kW (Max ₹24,000)",
    "Margao": "₹11,000 per kW (Max ₹22,000)",
    "Mapusa": "₹11,500 per kW (Max ₹23,000)",
    "Vasco da Gama": "₹12,200 per kW (Max ₹24,400)",
  },

  "Gujarat": {
    "Ahmedabad": "₹14,000 per kW (Max ₹28,000)",
    "Surat": "₹13,000 per kW (Max ₹26,000)",
    "Vadodara": "₹12,500 per kW (Max ₹25,000)",
    "Rajkot": "₹12,200 per kW (Max ₹24,400)",
    "Gandhinagar": "₹14,200 per kW (Max ₹28,400)",
    "Bhavnagar": "₹11,800 per kW (Max ₹23,600)",
  },

  "Haryana": {
    "Gurugram": "₹10,000 per kW (Max ₹20,000)",
    "Faridabad": "₹11,000 per kW (Max ₹22,000)",
    "Panipat": "₹10,500 per kW (Max ₹21,000)",
    "Ambala": "₹9,800 per kW (Max ₹19,600)",
    "Hisar": "₹10,200 per kW (Max ₹20,400)",
  },

  "Himachal Pradesh": {
    "Shimla": "₹15,000 per kW (Max ₹30,000)",
    "Manali": "₹14,000 per kW (Max ₹28,000)",
    "Dharamshala": "₹13,500 per kW (Max ₹27,000)",
    "Mandi": "₹12,200 per kW (Max ₹24,400)",
  },

  "Jharkhand": {
    "Ranchi": "₹9,000 per kW (Max ₹18,000)",
    "Jamshedpur": "₹10,000 per kW (Max ₹20,000)",
    "Dhanbad": "₹9,800 per kW (Max ₹19,600)",
    "Hazaribagh": "₹9,200 per kW (Max ₹18,400)",
    "Bokaro": "₹10,200 per kW (Max ₹20,400)",
  },



  "Kerala": {
    "Kochi": "₹10,000 per kW (Max ₹20,000)",
    "Thiruvananthapuram": "₹11,000 per kW (Max ₹22,000)",
    "Kozhikode": "₹10,800 per kW (Max ₹21,600)",
    "Thrissur": "₹10,500 per kW (Max ₹21,000)",
    "Kannur": "₹10,200 per kW (Max ₹20,400)",
  },

  "Madhya Pradesh": {
    "Indore": "₹9,500 per kW (Max ₹19,000)",
    "Bhopal": "₹10,500 per kW (Max ₹21,000)",
    "Jabalpur": "₹9,800 per kW (Max ₹19,600)",
    "Gwalior": "₹10,200 per kW (Max ₹20,400)",
    "Ujjain": "₹9,900 per kW (Max ₹19,800)",
  },

  "Maharashtra": {
    "Mumbai": "₹12,000 per kW (Max ₹24,000)",
    "Pune": "₹13,000 per kW (Max ₹26,000)",
    "Nagpur": "₹11,000 per kW (Max ₹22,000)",
    "Nashik": "₹12,200 per kW (Max ₹24,400)",
    "Thane": "₹12,500 per kW (Max ₹25,000)",
    "Aurangabad": "₹11,200 per kW (Max ₹22,400)",
  },

  "Manipur": {
    "Imphal": "₹15,000 per kW (Max ₹30,000)",
    "Thoubal": "₹14,200 per kW (Max ₹28,400)",
  },

  "Meghalaya": {
    "Shillong": "₹14,000 per kW (Max ₹28,000)",
    "Tura": "₹13,000 per kW (Max ₹26,000)",
  },

  "Mizoram": {
    "Aizawl": "₹15,000 per kW (Max ₹30,000)",
    "Lunglei": "₹14,200 per kW (Max ₹28,400)",
  },

  "Nagaland": {
    "Kohima": "₹13,000 per kW (Max ₹26,000)",
    "Dimapur": "₹12,200 per kW (Max ₹24,400)",
  },

  "Odisha": {
    "Bhubaneswar": "₹11,000 per kW (Max ₹22,000)",
    "Cuttack": "₹10,000 per kW (Max ₹20,000)",
    "Rourkela": "₹10,800 per kW (Max ₹21,600)",
    "Puri": "₹11,200 per kW (Max ₹22,400)",
  },



  "Rajasthan": {
    "Jaipur": "₹14,000 per kW (Max ₹28,000)",
    "Jodhpur": "₹13,000 per kW (Max ₹26,000)",
    "Udaipur": "₹12,500 per kW (Max ₹25,000)",
    "Kota": "₹12,200 per kW (Max ₹24,400)",
    "Ajmer": "₹12,000 per kW (Max ₹24,000)",
  },

  "Sikkim": {
    "Gangtok": "₹15,000 per kW (Max ₹30,000)",
    "Namchi": "₹14,000 per kW (Max ₹28,000)",
  },

  "Tamil Nadu": {
    "Chennai": "₹10,000 per kW (Max ₹20,000)",
    "Coimbatore": "₹12,000 per kW (Max ₹24,000)",
    "Madurai": "₹11,500 per kW (Max ₹23,000)",
    "Salem": "₹10,800 per kW (Max ₹21,600)",
    "Tiruchirappalli": "₹11,000 per kW (Max ₹22,000)",
  },

  "Telangana": {
    "Hyderabad": "₹12,000 per kW (Max ₹24,000)",
    "Warangal": "₹11,000 per kW (Max ₹22,000)",
    "Karimnagar": "₹10,500 per kW (Max ₹21,000)",
    "Nizamabad": "₹10,800 per kW (Max ₹21,600)",
  },

  "Tripura": {
    "Agartala": "₹10,500 per kW (Max ₹21,000)",
    "Udaipur": "₹10,200 per kW (Max ₹20,400)",
  },


  "Uttarakhand": {
    "Dehradun": "₹12,000 per kW (Max ₹24,000)",
    "Haridwar": "₹11,000 per kW (Max ₹22,000)",
    "Rishikesh": "₹11,500 per kW (Max ₹23,000)",
    "Haldwani": "₹10,800 per kW (Max ₹21,600)",
  },

  "West Bengal": {
    "Kolkata": "₹11,000 per kW (Max ₹22,000)",
    "Howrah": "₹10,500 per kW (Max ₹21,000)",
    "Durgapur": "₹10,800 per kW (Max ₹21,600)",
    "Siliguri": "₹10,200 per kW (Max ₹20,400)",
  },


};
