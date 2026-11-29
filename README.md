# SWAH 金刚系列钻具 — 双语产品站

静态站（nginx），端口 8692。

公网镜像（GitHub Pages，push main 自动部署）: https://aishui8633.github.io/swah-drill-tools-site/
仓库: https://github.com/aishui8633/swah-drill-tools-site (public)

## 内容
- 首页：hero 实物三图 + 四板块入口卡片
- hammers.html：17 系列 79 型号，筛选/搜索/分页/参数弹窗；系列卡片点击直达
- bits.html：12 系列 295 规格，搜索/分页
- structure.html：77 张爆炸结构图（竖放放大）+ 79 型号部件名称表弹窗
- compare.html：全参数对比表，搜索/分页
- 中英切换（localStorage 记忆）

## 部署
```sh
./run.sh          # 重建容器, restart=always, 只读挂载
```
或手动:
```sh
docker run -d --name drill-tools-site --restart always -p 8692:8692 \
  -v $PWD/www:/usr/share/nginx/html:ro \
  -v $PWD/nginx.conf:/etc/nginx/conf.d/default.conf:ro nginx:stable-alpine
```

## 可靠性要点（历史故障已修复）
- 目录/文件权限必须 a+rX（700 会导致 nginx 403）；run.sh 自动修正
- 不使用 open_file_cache（曾缓存旧文件长度导致 JS 截断）
- 静态 js/css 带 ?v= 版本号破 immutable 缓存；改代码须递增
- try_files 回退 index.html，未知路径不 403
- restart=always：容器崩溃/Docker 重启后自愈
