----------------------
-- Language options --
----------------------

pcall(vim.cmd.language, 'en_US.utf8')

----------------------------------
-- Required plugins and configs --
----------------------------------

-- user config
 
require('user')

-- user scripts

require('functions')

-- base config

require('config')
