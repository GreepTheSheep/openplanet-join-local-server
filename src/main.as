bool window_open = false;
string ip = "127.0.0.1";
string port = "2350";

string errorTxt = "";

bool hasPermissions() {
#if TMNEXT
    return Permissions::FindLocalServer();
#elif MP4
    return true;
#else
    return false;
#endif
}

void RenderMenu()
{
    if (!hasPermissions()) return;
	if(UI::MenuItem(Icons::Server + " Join Server by IP address", "", window_open)) {
		window_open = !window_open;
	}
    if(UI::MenuItem(Icons::Server + " Join localhost (port 2351)", "")) {
		CTrackMania@ app = cast<CTrackMania>(GetApp());
#if MP4
        auto appMP = cast<CGameManiaPlanet>(GetApp());
        if (appMP.LoadedManiaTitle is null){
            UI::ShowNotification("No titlepack loaded","Please enter a title pack before trying to connect to a server.", 5000);
        } else {
            string TitlePackId = appMP.LoadedManiaTitle.TitleId;
            app.ManiaPlanetScriptAPI.OpenLink("maniaplanet://#qjoin=127.0.0.1::2351@"+TitlePackId, CGameManiaPlanetScriptAPI::ELinkType::ManialinkBrowser);
        }
#elif TMNEXT
        app.ManiaPlanetScriptAPI.OpenLink("#qjoin=127.0.0.1::2351", CGameManiaPlanetScriptAPI::ELinkType::ManialinkBrowser);
#endif
	}
}

void RenderInterface() {
	if (!window_open) return;

    UI::SetNextWindowSize(440,240, UI::Cond::FirstUseEver);

	if (UI::Begin("Join Server by IP address", window_open)) {
#if MP4
        auto appMP = cast<CGameManiaPlanet>(GetApp());
        if (appMP.LoadedManiaTitle is null){
            UI::Text("\\$f00"+Icons::Key+"\\$z Please enter a title pack before trying to connect to a server.");
        } else {
            string TitlePackId = appMP.LoadedManiaTitle.TitleId;
#endif
            UI::Text("\\$f00"+Icons::Info+"\\$z Only local (private) IP addresses are permitted, because of the game limitations.");
            ip = UI::InputText("IP address", ip, UI::InputTextFlags(UI::InputTextFlags::AutoSelectAll));
            port = UI::InputText("Port", port, UI::InputTextFlags(UI::InputTextFlags::AutoSelectAll));
            if (hasPermissions() && UI::Button("Join")) {
                if(ip != "") {
                    if (Regex::IsMatch(ip, "^[0-9]+\\.[0-9]+\\.[0-9]+\\.[0-9]+$", Regex::Flags(Regex::Flags::CaseInsensitive | Regex::Flags::ECMAScript))){
                        if (
                            Regex::IsMatch(ip, "^10\\.[0-9]+\\.[0-9]+\\.[0-9]+$", Regex::Flags(Regex::Flags::CaseInsensitive | Regex::Flags::ECMAScript)) ||
                            Regex::IsMatch(ip, "^172\\.(1[6-9]|2[0-9]|3[0-1])\\.[0-9]+\\.[0-9]+$", Regex::Flags(Regex::Flags::CaseInsensitive | Regex::Flags::ECMAScript)) ||
                            Regex::IsMatch(ip, "^192\\.168\\.[0-9]+\\.[0-9]+$", Regex::Flags(Regex::Flags::CaseInsensitive | Regex::Flags::ECMAScript)) ||
                            Regex::IsMatch(ip, "^127\\.0\\.0\\.1$", Regex::Flags(Regex::Flags::CaseInsensitive | Regex::Flags::ECMAScript))
                        ){
                            CTrackMania@ app = cast<CTrackMania>(GetApp());
                            if (port == "") port = "2350";
                            print("Joining " + ip + ":" + port);
#if MP4
                            string manialink = "maniaplanet://#qjoin="+ip+"::"+port+"@"+TitlePackId;
#elif TMNEXT
                            string manialink = "#qjoin="+ip+"::"+port;
#endif
                            app.ManiaPlanetScriptAPI.OpenLink(manialink, CGameManiaPlanetScriptAPI::ELinkType::ManialinkBrowser);
                            errorTxt = "";
                        } else {
                            print("Not a private IP: "+ip);
                            errorTxt = "\\$f00This address is not a private address\\$z, please enter a private address such as 192.168.1.xx";
                        }
                    } else {
                        print("Unknown ip: "+ip);
                        errorTxt = "\\$f00Unknown IP\\$z, check your typings";
                    }
                } else {
                    print("Nothing is typed");
                    errorTxt = "\\$f00Nothing is typed\\$z";
                }
            }
            UI::Text(errorTxt);
#if MP4
        } // On TMNEXT this condition block does not exists (appMP.LoadedManiaTitle)
#endif
	}
	UI::End();
}