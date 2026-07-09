// 敏敏打卡日记 — Electron 预加载脚本
const { contextBridge, ipcRenderer } = require('electron/main');

// 安全地暴露 API 给渲染进程
contextBridge.exposeInMainWorld('electronAPI', {
  // 窗口控制
  minimize: () => ipcRenderer.invoke('window-minimize'),
  maximize: () => ipcRenderer.invoke('window-maximize'),
  close: () => ipcRenderer.invoke('window-close'),
  isMaximized: () => ipcRenderer.invoke('window-is-maximized'),

  // 监听窗口最大化状态变化
  onMaximizeChange: (callback) => {
    ipcRenderer.on('maximize-changed', (event, isMaximized) => callback(isMaximized));
  }
});
