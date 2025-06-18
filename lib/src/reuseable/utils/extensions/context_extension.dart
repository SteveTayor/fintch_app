import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";

extension ContextExtension on BuildContext {
  double get width => MediaQuery.of(this).size.width;

  double get height => MediaQuery.of(this).size.height;

  TextTheme get textTheme => Theme.of(this).textTheme;

  RouteSettings? get settings => ModalRoute.of(this)?.settings;

  Object? get args => ModalRoute.of(this)?.settings.arguments;

  Future<T?> push<T extends Object?>(Widget route) {
    return Navigator.of(this).push<T?>(
      CupertinoPageRoute(builder: (_) => route),
    );
  }

  Future<dynamic> pushReplacement<T extends Object?, TO extends Object?>(
    Widget route,
  ) {
    return Navigator.of(this).pushReplacement<T?, TO?>(
      CupertinoPageRoute(builder: (_) => route),
    );
  }

  double get _smallHeight => 640;
  double get _mediumHeight => 732;
  double get _largeHeight => 853;

  double get _smallWidth => 360;
  double get _mediumWidth => 412;
  double get _largeWidth => 480;

  T resolveHeight<T>({required T s, required T m, required T l}) {
    if (height >= _largeHeight) {
      debugPrint("screen height - large: $height");
      return l;
    }
    if (height >= _mediumHeight) {
      debugPrint("screen height - medium: $height");
      return m;
    }
    if (height >= _smallHeight) {
      debugPrint("screen height - small: $height");
      return s;
    }

    debugPrint("screen height - too small: $height");
    return s;
  }

  T resolveWidth<T>({required T s, required T m, required T l}) {
    if (width >= _largeWidth) {
      debugPrint("screen width - small: $width");
      return l;
    }
    if (width >= _mediumWidth) {
      debugPrint("screen width - medium: $width");
      return m;
    }
    if (width >= _smallWidth) {
      debugPrint("screen width - large: $width");
      return s;
    }

    return s;
  }

  T resolveSize<T>({required T s, required T m, required T l}) {
    debugPrint("Screen dimensions: Width = $width, Height = $height");

    // Prioritize height for breakpoint decision, but you can adjust this logic
    if (height >= _largeHeight || width >= _largeWidth) return l;
    if (height >= _mediumHeight || width >= _mediumWidth) return m;
    if (height >= _smallHeight || width >= _smallWidth) return s;

    return s; // Fallback for very small screens
  }
}
