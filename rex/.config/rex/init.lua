rex.bind('ctrl+a>ctrl+a', 'pane.send_key', { key = 'ctrl+a' })

rex.bind('ctrl+a>shift+\\', 'pane.split', { direction = 'right' })
rex.bind('ctrl+a>-', 'pane.split', { direction = 'down' })

rex.bind('ctrl+a>h', 'pane.focus', { direction = 'left' })
rex.bind('ctrl+a>j', 'pane.focus', { direction = 'down' })
rex.bind('ctrl+a>k', 'pane.focus', { direction = 'up' })
rex.bind('ctrl+a>l', 'pane.focus', { direction = 'right' })
rex.bind('ctrl+a>o', 'pane.focus_next')

rex.bind('ctrl+a>ctrl+h', 'client.tab.previous')
rex.bind('ctrl+a>ctrl+l', 'client.tab.next')

rex.bind('ctrl+a>shift+h', 'pane.resize', { direction = 'left' })
rex.bind('ctrl+a>shift+j', 'pane.resize', { direction = 'down' })
rex.bind('ctrl+a>shift+k', 'pane.resize', { direction = 'up' })
rex.bind('ctrl+a>shift+l', 'pane.resize', { direction = 'right' })

rex.bind('ctrl+a>c', 'client.tab.new')
rex.bind('ctrl+a>n', 'client.tab.next')
rex.bind('ctrl+a>p', 'client.tab.previous')
rex.bind('ctrl+a>,', 'client.tab.rename')
rex.bind('ctrl+a>x', 'pane.close')
rex.bind('ctrl+a>z', 'pane.zoom')
rex.bind('ctrl+a>[', 'pane.copy_mode.enter')
rex.bind('ctrl+a>s', 'session.switch')
for i = 1, 9 do
    rex.bind('ctrl+a>' .. i, 'client.tab.goto', { index = i })
end

rex.bind('cmd+s', 'client.sidebar.toggle')

rex.bind('ctrl+a>r', 'client.mode.enter', { name = 'resize' })
rex.mode('resize', { exclusive = true })
rex.bind('resize/h', 'pane.resize', { direction = 'left' })
rex.bind('resize/j', 'pane.resize', { direction = 'down' })
rex.bind('resize/k', 'pane.resize', { direction = 'up' })
rex.bind('resize/l', 'pane.resize', { direction = 'right' })
