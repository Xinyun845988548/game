# 彩蛋游戏系统

这是一个包含丰富彩蛋和成就系统的游戏框架。

## 功能特点

- **多种彩蛋类型**：
  - Konami代码彩蛋
  - 快速点击彩蛋
  - 颜色组合彩蛋
  - 隐藏区域彩蛋
  - 特殊日期彩蛋

- **成就系统**：
  - 自动解锁成就
  - 成就进度追踪
  - 成就通知

- **视觉特效**：
  - 点击特效
  - 成就解锁特效
  - 彩蛋激活特效

## 系统要求

- Java 8 或更高版本
- Maven 3.6 或更高版本

## 构建说明

使用Maven构建项目：

```bash
mvn clean package
```

这将在 `target` 目录下生成可执行的JAR文件。

## 运行说明

构建完成后，可以通过以下命令运行游戏：

```bash
java -jar target/easter-egg-game-1.0-SNAPSHOT.jar
```

或者直接双击生成的JAR文件（如果系统支持）。

## 彩蛋触发方式

1. **Konami代码**：输入上上下下左右左右BA
2. **快速点击**：在2秒内快速点击10次
3. **颜色组合**：按特定顺序选择颜色
4. **隐藏区域**：点击屏幕特定区域
5. **特殊日期**：在特殊日期（如节假日）启动游戏

## 项目结构

```
src/main/java/
├── Game.java                 # 游戏主类
├── GamePanel.java            # 游戏面板
├── GameObject.java           # 游戏对象基类
├── VisualEffect.java         # 视觉特效接口
├── EffectFactory.java        # 特效工厂
├── EasterEggSystem.java      # 彩蛋系统
├── EasterEggData.java        # 彩蛋数据
├── EasterEggListener.java    # 彩蛋监听器
├── AchievementSystem.java    # 成就系统
├── Achievement.java          # 成就类
└── AchievementListener.java  # 成就监听器
```

## 许可证

MIT License