// ignore_for_file: unused_field
import "dart:developer";
import "dart:io";

import "package:file_picker/file_picker.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/profile/add_documents_request.dart";

final addDocumentsProvider = ChangeNotifierProvider(
  (ref) => AddDocumentsProvider(
    ref.read(apiServiceProvider),
    ref,
  ),
);

class AddDocumentsProvider extends ChangeNotifier {
  final ApiService _service;
  final Ref _ref;
  AddDocumentsProvider(this._service, this._ref) {
    pageController.addListener(() {
      currentPage = pageController.page?.round() ?? 0;
      notifyListeners();
    });
  }
  int currentPage = 0;
  final pageController = PageController();

  final idNumberCtrl = TextEditingController();
  final otherDocCtrl = TextEditingController();

  String? idType;

  String allDocType = "PDF, PNG or JPG (max. 3MB)";
  String imageDocType = "PNG or JPG (max. 3MB)";
  String pdfDocType = "PDF (max. 3MB)";

  Map<String, dynamic> docs = {};

  void onIdTypeChanged(String? value) {
    if (value == null) return;
    idType = value;
    notifyListeners();
  }

  Future<void> onUploadDoc(
    String docType, [
    FileType fileType = FileType.image,
  ]) async {
    try {
      showLoading();
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: fileType,
      );

      if (result == null) {
        cancelLoading();
        return showText("You cancelled the operation"); // cancelled
      }
      File file = File(result.files.single.path!);
      showLoading("saving to cloud");
      String url = "";
      String ext = file.path.split(".").last;
      String errorMsg = "Failed to upload your document\nMake sure it is "
          "either an image or PDF file, and less than 3mb";
      if (ext == "jpeg") {
        url = await _service.uploadJpegDocument(
          docType: docType,
          file: file,
          errorMsg: errorMsg,
        );
      } else if (ext == "jpg") {
        url = await _service.uploadJpgDocument(
          docType: docType,
          file: file,
          errorMsg: errorMsg,
        );
      } else if (ext == "png") {
        url = await _service.uploadPngDocument(
          docType: docType,
          file: file,
          errorMsg: errorMsg,
        );
      } else if (ext == "pdf") {
        url = await _service.uploadJpegDocument(
          docType: docType,
          file: file,
          errorMsg: errorMsg,
        );
      } else {
        throw TradeLendaException(
          "The type of document you selected is invalid\nIt must "
          "either be png, jpg, jpeg or pdf",
        );
      }
      docs[docType] = url;
      notifyListeners();
      cancelLoading();
    } catch (e) {
      showError(e);
    }
  }

  void onRemoveDoc(String docType) {
    docs[docType] = null;
    notifyListeners();
  }

  void onNext() {
    if (currentPage == 4) {
      onSubmit();
      return;
    }
    try {
      pageController.nextPage(
        duration: Durations.medium4,
        curve: Curves.fastOutSlowIn,
      );
    } catch (e, s) {
      log("error:", stackTrace: s);
      showError(e);
    }
  }

  Future<void> onSubmit() async {
    try {
      // Check if at least one document is uploaded
      final hasAnyDoc =
          docs.values.any((v) => v != null && (v as String).isNotEmpty);
      if (!hasAnyDoc) {
        showErrorText("You haven't uploaded any document.");
        return;
      }
      final identityCardUrl = docs[DocTypeEnum.identityCard.name];
      if (identityCardUrl == null || identityCardUrl.toString().isEmpty) {
        showErrorText("Please upload a valid ID card document.");
        return;
      }

      if (idType == null) {
        showErrorText("Please select the type of ID card.");
        return;
      }

      if (idNumberCtrl.text.trim().isEmpty) {
        showErrorText("Please enter your ID card number.");
        return;
      }
      showLoading();
      var req = AddDocumentsRequest(
        validIdentificationType: idType!,
        validIdentification: idNumberCtrl.text.trim(),
        utilityBill: docs[DocTypeEnum.utilityBill.name] ?? "",
        signature: docs[DocTypeEnum.signature.name] ?? "",
        passport: idType == "International Passport"
            ? docs[DocTypeEnum.identityCard.name] ?? ""
            : "",
        bankStatement: docs[DocTypeEnum.bankStatement.name] ?? "",
        seal: docs[DocTypeEnum.seal.name] ?? "",
        cac7: docs[DocTypeEnum.cac7.name] ?? "",
        cac2: docs[DocTypeEnum.cac2.name] ?? "",
        cacCertificate: docs[DocTypeEnum.cacCertificate.name] ?? "",
        lpoFile: docs[DocTypeEnum.lpoFile.name] ?? "",
        proformaFile: docs[DocTypeEnum.proformaFile.name] ?? "",
        others: docs[DocTypeEnum.others.name] ?? "",
        othersName: otherDocCtrl.text.trim(),
        mermat: docs[DocTypeEnum.MERMAT.name] ?? "",
        personalPhoto: docs[DocTypeEnum.personalPhoto.name] ?? "",
        identityCard: docs[DocTypeEnum.identityCard.name] ?? "",
      );

      log(req.toString());

      await _service.saveDocuments(req);
      await _ref.read(globalProvider.notifier).getLoanDetails();
      showText("You have successfully uploaded your documents");
      navigator.pop();
    } catch (e, s) {
      log("error:", stackTrace: s);

      showError(e);
    }
  }

  void uploadAllDocs() {}
}

enum DocTypeEnum {
  utilityBill,
  signature,
  passport,
  bankStatement,
  seal,
  cac7,
  cac2,
  cacCertificate,
  lpoFile,
  proformaFile,
  others,
  // ignore: constant_identifier_names
  MERMAT,
  personalPhoto,
  identityCard,
}
