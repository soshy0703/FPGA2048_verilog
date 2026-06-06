# Vivado版本

使用Vivado 2017.4打开top2048V1\top2048.xpr

但实际上文件使用大佬suisuisi的工程修改来的，该工程为Vivado 2018.3的版本，我将top2048.xpr使用记事本编辑，将开头部分的

```
<Project Version="7" Minor="39" Path="D:/FPGA/FPGAandGames-main-2048/2048/verilog/top2048V1/top2048.xpr">
```

改为了

```
<Project Version="7" Minor="35" Path="D:/FPGA/FPGAandGames-main-2048/2048/verilog/top2048V1/top2048.xpr">
```

这样就可以用2017的版本打开2018，实际使用并没有遇到问题

这样即可编译下载。





