// Mixin is a class that contains methods for use by other classes without having to be the parent class of those other classes.

bool isEmailValid(String value) {
  return RegExp(
          r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
      .hasMatch(value);
}

bool isWebsiteValid(String value) {
  //return Uri.parse(value).isAbsolute;
  return RegExp(r"^[a-z0-9]+([\-\.]{1}[a-z0-9]+)*\.[a-z]{2,6}$")
      .hasMatch(value);
}

bool isYearEstablishValid(String value) {
  //return Uri.parse(value).isAbsolute;
  return RegExp(r"^[0-9]{4,4}$").hasMatch(value);
}
