# Jenkins CI 说明

学号：2024130064。

## 项目验证

环境：JDK17+、Maven3.9+、Git、已认证的GitHub CLI。

```sh
mvn -B test --file pom.xml
```

11个JUnit Jupiter测试包含33867个小图与独立BFS实现的比较。

## Jenkins任务

1. 创建Freestyle Project，Git源码为本仓库，分支为`*/dev`。
2. 选择Poll SCM，周期为`* * * * *`。
3. 将JDK、Maven和GitHub CLI加入构建环境PATH，复用已有安全认证，不将口令或Token写进仓库。
4. 运行`sh ci/jenkins-build.sh`。脚本先测试，成功后检查并创建dev到main的普通PR；已有PR时复用其链接。
5. 发布`target/surefire-reports/*.xml`作为JUnit结果。

本地实验控制器仅监听loopback，使用非管理员学生账号操作任务；公开仓库通过HTTPS正常校验证书进行检出。

## GitHub Actions实验记录

- [正确版本成功](https://github.com/Majeed711/Lab4-2024130064/actions/runs/46235738514)
- [故意错误预期导致失败](https://github.com/Majeed711/Lab4-2024130064/actions/runs/46235793952)
- [恢复正确预期后成功](https://github.com/Majeed711/Lab4-2024130064/actions/runs/46235855368)

失败演示只修改一处测试断言预期；恢复后，源代码和11个测试文件的内容与Lab2正确版本一致。每次提交可通过对应运行记录核对。
