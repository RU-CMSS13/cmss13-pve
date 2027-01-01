#define LOCAL_MUSIC_DIR "data/admin_music_uploads/"

/datum/media_response/var/music_asset

/proc/local_music_asset(source)
	var/static/regex/allowed = regex(@"^local:([0-9a-f]{32}\.(mp3|wav|ogg))$")
	if(!istext(source) || !allowed.Find(source))
		return
	var/asset = allowed.group[1]
	if(fexists("[LOCAL_MUSIC_DIR][asset]"))
		return asset

/proc/local_music_seconds(path)
	var/list/result = rustg_sound_length_list(list(path))
	var/duration = result[RUSTG_SOUNDLEN_SUCCESSES]?[path]
	return duration ? text2num("[duration]") / 10 : 0

/datum/admin_music_service/proc/local_response(source, client/requester)
	var/asset = local_music_asset(source)
	if(!asset)
		return
	var/path = "[LOCAL_MUSIC_DIR][asset]"
	var/seconds = local_music_seconds(path)
	if(seconds <= 0)
		return
	if(!SSassets.cache[asset])
		SSassets.transport.register_asset(asset, file(path))
	if(requester)
		SSassets.transport.send_assets(requester, list(asset))
	var/datum/media_response/result = new(SSassets.transport.get_asset_url(asset), null, 0, seconds)
	result.music_asset = asset
	return result

/datum/admin_music_panel
	var/list/upload_parts
	var/upload_key
	var/upload_tier
	var/upload_ack

/datum/admin_music_panel/proc/upload_part(list/params)
	var/key = params["key"]
	var/index = params["index"]
	var/chunk = params["chunk"]
	var/static/regex/base64 = regex(@"^[A-Za-z0-9+/]+={0,2}$")
	upload_ack = "error"
	if(!istext(key) || length(key) > 40 || !isnum(index) || index < 0 || index >= 1024)
		return TRUE
	if(!istext(chunk) || !length(chunk) || length(chunk) > 16384 || length(chunk) % 4 || !base64.Find(chunk))
		return TRUE
	if(!index)
		upload_key = key
		upload_parts = list()
		upload_tier = selected_tier_id
	if(key != upload_key || index != length(upload_parts) || !upload_parts || upload_tier != selected_tier_id)
		return TRUE
	upload_parts += chunk
	if(!params["last"])
		upload_ack = "[key]-[index]"
		return TRUE
	var/encoded = jointext(upload_parts, "")
	upload_parts = null
	upload_key = null
	var/ext = params["ext"]
	var/datum/admin_music_tier/tier = get_selected_tier()
	if(!tier || !(ext in list("mp3","ogg","wav")) || !istext(params["title"]))
		return TRUE
	var/size = length(encoded) / 4 * 3 - (copytext(encoded,-2) == "==" ? 2 : copytext(encoded,-1) == "=" ? 1 : 0)
	var/savefile/transfer = new
	var/resource
	try
		transfer.ImportText("audio", ". = filedata(\"name=track.[ext];length=[size];encoding=base64\",{\"[encoded]\"})")
		transfer["audio"] >> resource
	catch
		return TRUE
	if(!isfile(resource) || length(resource) != size)
		return TRUE
	var/asset = "[md5(resource)].[ext]"
	var/path = "[LOCAL_MUSIC_DIR][asset]"
	var/existed = fexists(path)
	if(!existed && !fcopy(resource, path))
		return TRUE
	var/seconds = local_music_seconds(path)
	if(seconds <= 0)
		if(!existed)
			fdel(path)
		return TRUE
	var/source = "local:[asset]"
	var/datum/admin_music_variant/track = GLOB.admin_music_service.find_variant_by_trimmed_url(tier, source)
	if(!track)
		track = get_selected_variant()
		if(!track || length(track.source_url))
			track = GLOB.admin_music_service.build_default_variant()
			tier.variants += track
		track.title = copytext_char(html_encode(params["title"]), 1, 121)
		track.source_url = source
		track.duration_seconds = max(1, round(seconds))
		dirty = TRUE
		log_admin("[key_name(holder)] imported music asset [asset]")
	selected_variant_id = REF(track)
	upload_ack = "[key]-[index]"
	return TRUE

#undef LOCAL_MUSIC_DIR
