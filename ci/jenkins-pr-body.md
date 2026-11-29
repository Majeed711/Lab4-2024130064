学号：2024130064

本PR由本地Jenkins的Poll SCM流程在Maven测试成功后创建，补充CI运行说明与可复用构建脚本。

验证：`mvn -B test --file pom.xml`，11项JUnit Jupiter测试全部通过，包括33867个小图与独立BFS实现的比较。

源代码与测试文件保持此前正确版本，未修改解题逻辑或测试预期。请按普通PR审阅。
