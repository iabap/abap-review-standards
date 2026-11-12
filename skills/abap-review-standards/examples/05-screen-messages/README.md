# 05 屏幕状态栏消息

- [REPORT](z_demo_selection_error.abap) 中维护程序描述「选择校验演示（Z_DEMO_SELECTION_ERROR）」及 P_AREA 选择文本「场景」。错误输入在原选择屏幕修正。
- [模块池](sapmz_demo_scene.abap) 创建 0100 普通屏幕，下一屏幕 0100，绑定 GV_SCENE 和 GV_NOTE 输入框、GV_OK 命令字段，使用 [流程逻辑](0100.dynpro.txt)。在 MAIN 状态维护 APPLY（确认）及返回／退出／取消（E 类型退出命令）。通过目标标准工具维护指向 0100 的教学事务。
- [ALV 片段](alv_callback.abap) 绑定到使用 GV_SCENE 的调用 REPORT。将 APPLY 映射到 GUI 状态，在回调中根据验证结果决定是否继续。

输入 INVALID 后点执行，预期原屏幕状态栏提示「请输入已配置的示例场景 DEMO」。检查其他输入保留且没有执行后续动作。更改为 DEMO 后成功。若 PAI 报错后字段无法编辑，检查 FIELD／CHAIN 关联。若 ALV 红色消息后仍执行动作，检查调用方是否判断 CV_OK 并立即退出失败分支。GUI 按 GUI-TEST-01 由用户确认。
