package com.poselib.app;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

/** 关于 + 设置（含软件更新） */
public class AboutActivity extends BaseActivity {

    private static final String UPDATE_URL = "https://wwbmz.lanzoul.com/b0fqtcmid";
    private static final String UPDATE_PWD = "5ylj";

    @Override
    protected void onCreate(android.os.Bundle b) {
        super.onCreate(b);
        baseInit();

        LinearLayout page = Ui.col(this);
        root.addView(page, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        page.addView(topBar("关于", true, null, "美拍姿势库 " + version()));

        ScrollView sv = new ScrollView(this);
        sv.setVerticalScrollBarEnabled(false);
        page.addView(sv, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        LinearLayout list = Ui.col(this);
        list.setPadding(Ui.dp(this, 14), Ui.dp(this, 2), Ui.dp(this, 14), Ui.dp(this, 30));
        sv.addView(list);

        list.addView(brandCard());
        list.addView(title("设置"));
        list.addView(settingsCard());
        list.addView(title("说明与许可"));
        list.addView(licenseCard());
    }

    /** 当前安装的版本名（每次改版自动变化） */
    private String version() {
        try {
            return getPackageManager().getPackageInfo(getPackageName(), 0).versionName;
        } catch (Throwable e) {
            return "V1.0";
        }
    }

    private View title(String t) {
        TextView v = Ui.text(this, t, 13.5f, s.text, true);
        v.setPadding(Ui.dp(this, 2), Ui.dp(this, 20), 0, Ui.dp(this, 8));
        return v;
    }

    private View brandCard() {
        LinearLayout card = Ui.col(this);
        card.setBackground(Ui.round(this, s.surface, 16));
        card.setPadding(Ui.dp(this, 16), Ui.dp(this, 16), Ui.dp(this, 16), Ui.dp(this, 16));

        LinearLayout row = Ui.row(this);
        row.setGravity(Gravity.CENTER_VERTICAL);

        LinearLayout col = Ui.col(this);
        col.setLayoutParams(new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        col.addView(Ui.text(this, "美拍姿势库", 16, s.text, true));
        TextView ver = Ui.text(this, version() + " · 内置 " + App.app().library.total
                + " 张原图姿势", 10.5f, s.text2, false);
        ver.setPadding(0, Ui.dp(this, 3), 0, 0);
        col.addView(ver);
        row.addView(col);
        card.addView(row);

        TextView h1 = Ui.text(this, "开发初衷", 12.5f, s.text, true);
        h1.setPadding(0, Ui.dp(this, 14), 0, Ui.dp(this, 7));
        card.addView(h1);

        TextView desc = Ui.text(this, "自己拍照时最怕两件事：不知道手往哪放，一站到镜头前不知道怎么摆姿势。网上姿势图不少，但要么散在各处，要么被压得模糊，翻两张就得等加载。索性把整理的素材做成一个能离线看的姿势库：挑一张，照着画面里的人物站位、手部动作、机位角度摆，根据人物占屏幕大小来判断镜头远近,按下快门就行。内容还有拍照话术，未来还想加进去专业的参数技巧，摄影公式等，目前还有很多分类但没加进来不然软件大小超标了。前期整理的都是20k到80K大小的图片，后来想不能为了大小而不清晰，后边的目录清晰度几乎都还是可以的。这个可以调。但是现在只有个人在用，目前没选定方案。仅供学习拍照，非盈利非商业，愿大家记录下美好的一切！（学习永无止尽，青春值得记录）", 12, s.text, false);
        desc.setLineSpacing(Ui.dp(this, 4), 1f);
        card.addView(desc);

        TextView h2 = Ui.text(this, "主要功能", 12.5f, s.text, true);
        h2.setPadding(0, Ui.dp(this, 16), 0, Ui.dp(this, 7));
        card.addView(h2);

        StringBuilder cats = new StringBuilder();
        for (int i = 0; i < App.app().library.root.size(); i++) {
            if (i > 0) cats.append("、");
            cats.append(App.app().library.root.get(i));
        }
        StringBuilder rnd = new StringBuilder();
        for (int i = 0; i < App.app().library.randomNodes.size(); i++) {
            if (i > 0) rnd.append("、");
            rnd.append(App.app().library.randomNodes.get(i));
        }

        TextView list = Ui.text(this, "1. 内置 " + App.app().library.total + " 张真人姿势原图，按 "
                + App.app().library.root.size() + " 个一级分类整理：" + cats + "。\n\n"
                + "2. 首页分「快速分类」「目录分类」两组，一行三宫格；长按可调顺序、隐藏分类，标题栏可恢复显示。\n\n"
                + "3. 分类页宫格列数可切 2/3/4/5/6，默认一行 2 张、一页 4 图。\n\n"
                + "4. 图片不压缩、不生成缩略图，网格按需采样解码，点开大图再换高清，滑动时预加载相邻几张。\n\n"
                + "5. 大图页：左右横滑换图、双指缩放、双击放大还原；只有未放大时横滑才切图，放大状态横滑是拖动看细节。\n\n"
                + "6. 大图底部 6 个键：收藏、镜像、学会、保存、分享、删除。镜像可左右翻转，方便对着镜子摆。\n\n"
                + "7. 每张图下方只有「提示」+ 一句话拍摄技巧，没有难度星级、没有倒计时。\n\n"
                + "8. 收藏、历史、已学会三个清单，加上每日打卡和连续天数。\n\n"
                + "9. 「我的」数据页：累计浏览张数、收藏总数、最常看的分类、放大查看次数、累计使用时长、单次最长浏览、已学会数量；反馈意见计入活跃分，全网卡片展示使用人数与大致排名。\n\n"
                + "10. 随机一张只从" + rnd + "等分类里抽，不会蹦出偏门的图。\n\n"
                + "11. 拍照技巧 8 个图文主题：数码相机、安卓手机、AI 修图、参数设置、苹果手机、华为、OPPO、荣耀。\n\n"
                + "12. 侧栏还有「AI 修图软件推荐」，默认折叠，点标题才展开；点条目只复制官网或下载链接，不自动跳转。", 12, s.text, false);
        list.setLineSpacing(Ui.dp(this, 4), 1f);
        card.addView(list);
        return card;
    }

    private View settingsCard() {
        LinearLayout card = Ui.col(this);
        card.setBackground(Ui.round(this, s.surface, 14));

        card.addView(settingBlock("文字大小",
                new String[]{"极小", "小", "标准", "大"}, App.p().ts(), 0));
        card.addView(Ui.divider(this, s.divider));

        card.addView(settingBlock("深色模式",
                new String[]{"关", "开"}, App.p().dark() ? 1 : 0, 1));
        card.addView(Ui.divider(this, s.divider));

        card.addView(settingBlock("默认镜像",
                new String[]{"关", "开"}, App.p().mirror() ? 1 : 0, 2));
        card.addView(Ui.divider(this, s.divider));

        card.addView(settingBlock("宫格列数",
                new String[]{"2 列", "3 列", "4 列", "5 列", "6 列"},
                App.p().columns() - 2, 3));
        card.addView(Ui.divider(this, s.divider));

        card.addView(settingRow("恢复被删除的图片", App.p().hidden().size() + " 张已移除",
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        if (App.p().hidden().isEmpty()) {
                            Toast.makeText(AboutActivity.this, "没有移除过的图片",
                                    Toast.LENGTH_SHORT).show();
                            return;
                        }
                        new AlertDialog.Builder(AboutActivity.this)
                                .setTitle("恢复全部图片？")
                                .setMessage("会把之前从图库移除的 " + App.p().hidden().size()
                                        + " 张图全部放回来。")
                                .setNegativeButton("取消", null)
                                .setPositiveButton("恢复", new DialogInterface.OnClickListener() {
                                    @Override
                                    public void onClick(DialogInterface d, int which) {
                                        App.p().unhideAll();
                                        App.app().library.invalidate();
                                        recreate();
                                    }
                                }).show();
                    }
                }));

        card.addView(settingRowAccent("一键恢复默认设置", "重置界面与首页布局",
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        new AlertDialog.Builder(AboutActivity.this)
                                .setTitle("一键恢复默认设置")
                                .setMessage("文字大小、深色模式、默认镜像、宫格列数、首页排序与隐藏将恢复默认；"
                                        + "收藏、学会、历史和打卡记录保留。")
                                .setNegativeButton("取消", null)
                                .setPositiveButton("恢复默认", new DialogInterface.OnClickListener() {
                                    @Override
                                    public void onClick(DialogInterface d, int which) {
                                        App.p().resetDefaults();
                                        App.app().refreshStyle();
                                        recreate();
                                    }
                                }).show();
                    }
                }));

        card.addView(settingRowAccent("软件更新", "蓝奏云 · 密码 " + UPDATE_PWD,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        update();
                    }
                }));

        return card;
    }

    /** 设置项：标题 + 一行可直接点选的选项，不再弹二次选择框 */
    private View settingBlock(String label, String[] names, int selected, final int kind) {
        LinearLayout box = Ui.col(this);
        box.setPadding(Ui.dp(this, 14), Ui.dp(this, 14), Ui.dp(this, 14), Ui.dp(this, 10));

        box.addView(Ui.text(this, label, 13, s.text, false));

        LinearLayout chips = Ui.row(this);
        LinearLayout.LayoutParams cLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        cLp.topMargin = Ui.dp(this, 10);
        chips.setLayoutParams(cLp);

        for (int i = 0; i < names.length; i++) {
            final int idx = i;
            boolean on = i == selected;
            TextView chip = Ui.text(this, names[i], 11, on ? 0xFFFFFFFF : s.text2, on);
            chip.setGravity(Gravity.CENTER);
            chip.setBackground(Ui.round(this, on ? s.accent : s.surface2, 10));
            chip.setPadding(Ui.dp(this, 12), Ui.dp(this, 7), Ui.dp(this, 12), Ui.dp(this, 7));
            LinearLayout.LayoutParams chLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            chLp.rightMargin = Ui.dp(this, 8);
            chip.setLayoutParams(chLp);
            chip.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    switch (kind) {
                        case 0:
                            App.p().setTs(idx);
                            break;
                        case 1:
                            App.p().setDark(idx == 1);
                            break;
                        case 2:
                            App.p().setMirror(idx == 1);
                            break;
                        case 3:
                            App.p().setColumns(idx + 2);
                            break;
                    }
                    App.app().refreshStyle();
                    recreate();
                }
            });
            chips.addView(chip);
        }
        box.addView(chips);
        return box;
    }

    private View settingRow(String label, String value, View.OnClickListener l) {
        return setting(label, value, l, s.text, false);
    }

    private View settingRowAccent(String label, String value, View.OnClickListener l) {
        return setting(label, value, l, s.accent, true);
    }

    private View setting(String label, String value, View.OnClickListener l,
                         int labelColor, boolean hasArrow) {
        LinearLayout row = Ui.row(this);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(Ui.dp(this, 14), Ui.dp(this, 14), Ui.dp(this, 14), Ui.dp(this, 14));
        row.setOnClickListener(l);

        TextView t = Ui.text(this, label, 13, labelColor, false);
        t.setLayoutParams(new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        row.addView(t);

        TextView v = Ui.text(this, value, 11, s.text2, false);
        v.setPadding(0, 0, Ui.dp(this, 4), 0);
        row.addView(v);
        if (hasArrow) row.addView(Ui.text(this, "›", 14, s.text2, false));
        return row;
    }

    private void update() {
        try {
            Intent i = new Intent(Intent.ACTION_VIEW, Uri.parse(UPDATE_URL));
            startActivity(i);
            Toast.makeText(this, "已打开蓝奏云，提取密码 " + UPDATE_PWD,
                    Toast.LENGTH_LONG).show();
        } catch (Throwable e) {
            Toast.makeText(this, "没有可用的浏览器，请手动访问 " + UPDATE_URL,
                    Toast.LENGTH_LONG).show();
        }
    }

    /** 说明与许可：用途、非商业约定、侵权处理 */
    private View licenseCard() {
        LinearLayout card = Ui.col(this);
        card.setBackground(Ui.round(this, s.surface, 14));
        card.setPadding(Ui.dp(this, 14), Ui.dp(this, 12), Ui.dp(this, 14), Ui.dp(this, 12));

        String[] items = {
                "本软件主要用于学习拍照姿势，帮助更多人了解站位、手部动作、机位角度与镜头距离，从容拍出满意照片。",
                "仅供个人学习拍照参考，非盈利、非商业；请勿用于商业用途、二次打包牟利或违法违规场景。",
                "图片内容如有侵权问题，请在「反馈」里说明图片编号，核实后第一时间删除相关图片。",
                "学习永无止尽，青春值得记录，愿大家记录下美好的一切！",
        };
        for (String item : items) {
            TextView t = Ui.text(this, "· " + item, 11.5f, s.text, false);
            t.setLineSpacing(Ui.dp(this, 3), 1f);
            t.setPadding(0, Ui.dp(this, 4), 0, Ui.dp(this, 4));
            card.addView(t);
        }
        return card;
    }
}
