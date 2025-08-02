class UserDataModal {
  final String text;
  final String imageUrl;

  UserDataModal({required this.text, required this.imageUrl});
}

List<UserDataModal> userList = [
  UserDataModal(text: "Loans\nUpdate", imageUrl: "https://www.shutterstock.com/shutterstock/photos/2126558942/display_1500/stock-photo-double-exposure-of-rows-of-coins-for-finance-and-business-concept-on-city-and-bokeh-of-light-2126558942.jpg",),
  UserDataModal(text: "Insurance\nOffer", imageUrl: ""),
  UserDataModal(text: "Savings\nSave Daily,Gold Sip", imageUrl: ""),
  UserDataModal(text: "Travel & Transit\nFlight,Train,Bus\nHotel,Metro\nIndiGo Sale", imageUrl: ""),
  UserDataModal(text: "Mutual Funds\nSIPs & Investments", imageUrl: ""),
];