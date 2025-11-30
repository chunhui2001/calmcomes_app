
part of "index_screen.dart";

extension _IndexScreenExt on _IndexScreen {

  Padding buildPadding2() {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          BuildImageButton(
            imagePath:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQNOHZTjTNfzlxgkO93TgCsYgk4jTU9Cm0zDA&s",
            text: "每日签到",
          ),
          BuildImageButton(
            imagePath:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTRID1nRkaZ3Ysi0wXgi_99ZYzNZojJ2F2umQ&s",
            text: "邀请返佣",
          ),
          BuildImageButton(
            imagePath:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSNT92999_I2LbKoXGIM6jP22Ek-SNIgwAhBg&s",
            text: "会员中心",
          ),
          BuildImageButton(
            imagePath:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRWeM3wSpm-x7hk_SltDW5urc7JCK_G8HlcIQ&s",
            text: "领券中心",
          ),
          BuildImageButton(
            imagePath:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxs-cOG-HxLY0l1FYIxjfo_AU5Ddidu1WSTA&s",
            text: "招聘合作",
          ),
        ],
      ),
    );
  }

  Padding buildPadding1() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          BuildImageButton(
            imagePath:
            "https://www.pngplay.com/wp-content/uploads/13/Symbol-Logo-Transparent-Image.png",
            text: "技师",
            onTap: () {
              Navigate.push(context, WaitersScreen.routeName, WaitersScreen());
            }
          ),
          BuildImageButton(
            imagePath:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3DuUXG2ue_bB3rkt_3mFVm_ofkL1jyq_tRw&s",
            text: "严选",
          ),
          BuildImageButton(
            imagePath:
            "https://images.vexels.com/media/users/3/142789/isolated/preview/2bfb04ad814c4995f0c537c68db5cd0b-multicolor-swirls-circle-logo.png",
            text: "理疗师",
          ),
          BuildImageButton(
            imagePath:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSG_to1asTtxYyJbtVoAx1UgB9ZkcKAXSx9aw&s",
            text: "特惠专区",
          ),
          BuildImageButton(
            imagePath:
            "https://cdn.pixabay.com/photo/2017/03/16/21/18/logo-2150297_640.png",
            text: "榜单",
          ),
        ],
      ),
    );
  }
}
