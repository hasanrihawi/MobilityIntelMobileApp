class ReportPostType {
  int typeId;
  String type;
  String description;

  ReportPostType({this.typeId, this.type, this.description});

  static List<ReportPostType> getReportPostType() {
    return <ReportPostType>[
      ReportPostType(
          typeId: 0,
          type: "It's suspicious or spam",
          description:
              "Fake account, hasgtags not related, spaming in replay,Scam or other"),
      ReportPostType(
          typeId: 1,
          type: "It's abusive or harmful",
          description:
              "Dissrespectful or offensive, include targeted harassment, self harm or suicide and other"),
      ReportPostType(
          typeId: 2,
          type: "ٍShouldn't be here",
          description:
              "hate speech or symbols,Violence or dangerous organisations or other"),
      ReportPostType(
          typeId: 3, type: "Intellectual property violation", description: ""),
      ReportPostType(
          typeId: 4, type: "Nudity or sexual activity", description: ""),
      ReportPostType(typeId: 5, type: "Others", description: ""),
    ];
  }
}
