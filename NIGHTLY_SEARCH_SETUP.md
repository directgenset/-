# GENSET AI DESK 4.0 夜间自动搜客

1. 启动 4.0，在「AI模型中心」配置 DeepSeek API Key、Brave Search API Key。
2. 填写夜间搜客时间（24 小时制 HH:MM）、明确的国家/市场与客户类型指令，并勾选启用后保存。
3. 关闭程序也可以执行计划任务；电脑必须在计划时间开机并联网。Windows 任务计划使用当前 Windows 用户权限运行。
4. 双击「INSTALL_NIGHTLY_TASK.bat」注册每日任务。修改时间后需重新运行安装脚本。
5. 双击「UNINSTALL_NIGHTLY_TASK.bat」移除计划任务。

夜间任务只执行 AI 模型中心保存的那一条开发指令，不会自行扩展国家、地区或产品市场；每次最多重试 3 次。候选只进入「已找到的优质客户」待审核队列，不会自动导入 CRM。客户动态不会定期自动刷新。

日志：`%LOCALAPPDATA%\\GensetAIDesk4_Test\\nightly_quality_search.log`
任务记录：程序内「已找到的优质客户」→「任务记录 / 失败重试」。
通知：Windows 通知区域气泡提示；若系统关闭通知或用户未登录，仍会保留日志。
