--[[pod_format="raw",created="2026-12-17 01:17:54",modified="2026-12-17 01:17:54",prog="bbs://piconet_explorer-15.p64",revision=0]]
--[[	Thanks for using PicoNet Sitebuilder! I look forward
	to seeing your picosite! In order to make this available
	on PicoNet Explorer, you'll need to upload this lua file
	somewhere on the internet that you can get a link to it.
	Then, you'll want to go to the following thread:
	
		https://www.lexaloffle.com/bbs/?tid=140960
	
	and post your link based on the format provided there.
	it's  very possible that this format could change slightly
	and so I will not be listing that here just yet.
]]

	p = {
	title="untitled_page ",
	g=create_gui({
		x=0,y=0,
		width=300,height=300,
		fgcol = 0x090d
	}),
	copybuttons = {},
	init = function(self,explorer)
		local page = self
		add(self.copybuttons, self.g:attach({
			x=227.0, y=107.0, width=24, height=24,
			event = function(self,msg)
				if(msg.event == "release") then
					set_clipboard("--[[pod,pod_type=\"image\"]]unpod(\""..page.image2_raw.."\")")
					notify("image userdata added to clipboard")
				end
			end
		}))
		add(self.copybuttons, self.g:attach({
			x=34.0, y=81.0, width=24, height=24,
			event = function(self,msg)
				if(msg.event == "release") then
					set_clipboard("--[[pod,pod_type=\"image\"]]unpod(\""..page.image3_raw.."\")")
					notify("image userdata added to clipboard")
				end
			end
		}))
		add(self.copybuttons, self.g:attach({
			x=134.0, y=47.0, width=24, height=24,
			event = function(self,msg)
				if(msg.event == "release") then
					set_clipboard("--[[pod,pod_type=\"image\"]]unpod(\""..page.image4_raw.."\")")
					notify("image userdata added to clipboard")
				end
			end
		}))
		self.button6 = self.g:attach_button({
			x=117.5, y=85.5, width=53, height=13,
			label="DOWNLOAD ",
			click=function()
				download("https://raw.githubusercontent.com/JakobDanielsen/piconet-carts-raw/main/guinness.p8.png")
			end
		})
		self.button7 = self.g:attach_button({
			x=21.5, y=117.5, width=53, height=13,
			label="DOWNLOAD ",
			click=function()
				download("https://raw.githubusercontent.com/JakobDanielsen/piconet-carts-raw/main/elkmoose.p8.png")
			end
		})
		self.button8 = self.g:attach_button({
			x=211.5, y=142.5, width=53, height=13,
			label="DOWNLOAD ",
			click=function()
				download("https://raw.githubusercontent.com/JakobDanielsen/piconet-carts-raw/main/escape_of_the_pils.p8.png")
			end
		})
	end,
	get_gui = function(self,explorer)
		return self.g
	end,
	draw = function(self,explorer)
		cls(0)
		palt(0)
		palt(0, true)
		sspr(self.image2, 0, 0, 8,8,227.0,107.0,24,24)
		palt()
		palt(0)
		palt(0, true)
		sspr(self.image3, 0, 0, 8,8,34.0,81.0,24,24)
		palt()
		palt(0)
		palt(0, true)
		sspr(self.image4, 0, 0, 8,8,134.0,47.0,24,24)
		palt()
		print("Jagob_'s PICO-8 vault ",7.0,9.0,7)
		print("#1 ",114.0,50.0,10)
		print("#2 ",15.0,87.0,6)
		print("#3 ",202.0,111.0,25)
		
	end,
	update = function(self,explorer)
		
	end,
	image2_raw = "b64:bHo0ACIAAAAlAAAA9AlweHUAQyAICAQGJwYgRyApBwkgSSAEKQQEAFAgBicGIA==",
	image2 = unpod("b64:bHo0ACIAAAAlAAAA9AlweHUAQyAICAQGJwYgRyApBwkgSSAEKQQEAFAgBicGIA=="),
	image3_raw = "b64:bHo0ACQAAAAiAAAA8BNweHUAQyAICASgBgAGMA0GBQYNMCVAARVAIUAhMAEFAQUQ",
	image3 = unpod("b64:bHo0ACQAAAAiAAAA8BNweHUAQyAICASgBgAGMA0GBQYNMCVAARVAIUAhMAEFAQUQ"),
	image4_raw = "b64:bHo0ACAAAAAjAAAA9AdweHUAQyAICAQGJwYgRyBEIEQgAiQCBABQIAYnBiA=",
	image4 = unpod("b64:bHo0ACAAAAAjAAAA9AdweHUAQyAICAQGJwYgRyBEIEQgAiQCBABQIAYnBiA=")
}