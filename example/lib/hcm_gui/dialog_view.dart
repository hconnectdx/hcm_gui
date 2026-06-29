import 'package:flutter/material.dart';
import 'package:hcm_gui/component/button/hc_button.dart';
import 'package:hcm_gui/component/dialog/dialog.dart';
import 'package:hcm_gui/hc_gui.dart';

class DialogView extends StatelessWidget {
  const DialogView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            HCButton.textButton(
              '1Msg 1Button',
              () => HCDialog.textDialog(
                  msg: "메시지를 입력하세요.", () => print('click!')),
            ),
            HCButton.outlineButton(
              "1Msg 2Button",
              () => HCDialog.textDialog2Button(
                  () => print("1"), () => print("2"),
                  msg: "메세지를 입력하세요"),
            ),
            HCButton.outlineButton(
              '2Msg 2Button',
              () => HCDialog.textDialog2Msg2Button(() => null, () => null,
                  mainMsg: "예약을 취소할 경우 자동으로\n결제취소 처리됩니다.",
                  subMsg: "정말로 취소하시겠습니까?"),
            ),
            HCButton.outlineButton(
                '날짜 조회 팝업',
                () => HCDialog.dateSearchDialog2Msg2Button(context, () {
                      HCGui.dialogHost.dismiss();
                    }, (DateTime startDate, DateTime endDate) {
                      print(startDate.toString());
                      print(endDate.toString());
                    },
                        mainMsg: '조회기간',
                        subMsg: '최근 3년 내 최대 90일간 내역만 조회 가능합니다.')),
            HCButton.outlineButton(
              '블루투스 측정 중\n다이얼 로그',
              () => HCDialog.showMeasureLottieDialog(
                  title: '측정 중',
                  description: '데이터 측정중입니다.\n측정 시간은 30초 가량 소요됩니다.'),
            ),
          ],
        ),
      ),
    );
  }
}
