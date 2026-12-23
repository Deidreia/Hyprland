return {
  'mrcjkb/rustaceanvim',
  version = '^6', -- Check the repo for the latest major release
  lazy = false,   -- This plugin is already lazy-loaded by design
}




-- return {
--   {
--     "mrcjkb/rustaceanvim",
--     opts = {
--       server = {
--         default_settings = {
--           ["rust-analyzer"] = {
--             cargo = {
--               allFeatures = true,
--             },
--             checkOnSave = {
--               command = "clippy",
--             },
--           },
--         },
--       },
--     },
--   },
-- }

