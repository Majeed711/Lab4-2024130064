# Lab4 开源软件开发中的 DevOps

学号：2024130064

将 Lab2 第9题已修复的二分图判断程序及11个JUnit Jupiter测试导入标准Maven目录。

## 环境与运行

JDK 17+、Maven 3.9+。在仓库根目录执行：

```sh
mvn -B test
```

测试包括边界、奇偶环、最大规模，以及33867个小图与独立BFS实现的对照。

## CI 记录

GitHub Actions在push和pull_request时运行Maven测试。实验会保留正确版本、故意修改测试预期造成失败、恢复正确预期的提交记录。

Jenkins在本地以Poll SCM检查dev分支，测试成功后通过GitHub CLI提交普通PR。

详细配置见[CI运行说明](CI.md)。
