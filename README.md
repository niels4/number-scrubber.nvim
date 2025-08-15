# Number-Scrubber

LSP based plugin that allows users to use mouse drag actions to adjust numbers in neovim.

## Installation

First install the number-scrubber LSP server.

```sh
npm install -g number-scrubber
```

websocket-text-relay.nvim can be installed using [lazy.nvim](https://github.com/rockerBOO/lazy.nvim).

Add the following line to your Neovim configuration to install websocket-text-relay.nvim:

```lua
require('lazy').setup {

  { 'niels4/number-scrubber.nvim', opts = {} }

}
```

## Usage

While in a text editor, right click on a number and drag the mouse left or right. Release the right mouse button to
stop updating.

Use alongside [websocket-text-relay.nvim](https://github.com/niels4/websocket-text-relay.nvim) to see your changes
in your web app instantly.


## Alpha status

This plugin is experimental and still in alpha status, there are some known issues.

I created this tool because I needed it for my own projects. I'm publishing it on github so its easier
to install and to share with others that may find it useful.


## Known issues

- When using multiple monitors on a mac, make sure the left most monitor is your primary monitor. Otherwise
any mouse coordinates in that monitor will be negative, and the underlying node module (robotjs) has trouble handling
mouse positions with negative coordinates

- Sometimes its possible to release the right mouse button while the cursor is outside of the editor window. This
will get you stuck in a dragging state. To fix this, simply press and release the right mouse button again while the cursor
is over the editor window.

- number-scrubber only been tested using MacOS. In theory robotjs should also work on linux and windows machines, but I haven't
been able to test that myself yet.
