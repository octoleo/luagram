-- Generated from Telegram API declarations by tools/schema.sh. See docs/schema.md.
return {layer = 237,
[0] = [[

012573e2 account.reportSimBindDiagnostics qoUpdates events:voInputSimBindDiagnosticEvent
032512c5 payments.getStarsSubscriptions qopayments.StarsStatus flags:# missing_balance:0t peer:oInputPeer offset:s
032da4cf account.verifyEmail qoaccount.EmailVerified purpose:oEmailVerifyPurpose verification:oEmailVerification
0330e77f messages.sendMedia qoUpdates flags:# silent:5t background:6t clear_draft:7t noforwards:14t update_stickersets_order:15t invert_media:16t allow_paid_floodskip:19t peer:oInputPeer reply_to:0oInputReplyTo media:oInputMedia message:s random_id:l reply_markup:2oReplyMarkup entities:3voMessageEntity schedule_date:10i schedule_repeat_period:24i send_as:13oInputPeer quick_reply_shortcut:17oInputQuickReplyShortcut effect:18l allow_paid_stars:21l suggested_post:22oSuggestedPost
0388a3b5 photos.uploadProfilePhoto qophotos.Photo flags:# fallback:3t bot:5oInputUser file:0oInputFile video:1oInputFile video_start_ts:2d video_emoji_markup:4oVideoSize
038a08d3 help.getUserInfo qohelp.UserInfo user_id:oInputUser
03e968b8 account.reportSimState qoUpdates flags:# sim_present:0t sim_changed:1t sim:2oInputSimInfo
]],
[1] = [[

041845db phone.getGroupCall qophone.GroupCall call:oInputGroupCall limit:i
042f1f61 premium.getBoostsStatus qopremium.BoostsStatus peer:oInputPeer
04f1aaa9 messages.getFavedStickers qomessages.FavedStickers hash:l
0517165a bots.setBotCommands qB scope:oBotCommandScope lang_code:s commands:voBotCommand
053ca973 bots.toggleUsername qB bot:oInputUser username:s active:B
0589ee75 messages.editFactCheck qoUpdates peer:oInputPeer msg_id:i text:oTextWithEntities
05a954c0 messages.receivedMessages qvoReceivedNotifyMessage max_id:i
05f58d0f contacts.search qocontacts.Found flags:# broadcasts:0t bots:1t q:s limit:i
062dd747 messages.unpinAllMessages qomessages.AffectedHistory flags:# peer:oInputPeer top_msg_id:0i saved_peer_id:1oInputPeer
068509ac wallet.setCardStickers qowallet.Card flags:# stickers:voInputWalletCardSticker bg_nft_address:0s
06dd654c account.getReactionsNotifySettings qoReactionsNotifySettings
06de6392 bots.toggleUserEmojiStatusPermission qB bot:oInputUser enabled:B
072d2ef7 messages.transcribeAudioFile qomessages.TranscribedAudio file:oInputFile
07967d36 account.getWallPapers qoaccount.WallPapers hash:l
]],
[2] = [[

081202c9 messages.setChatTheme qoUpdates peer:oInputPeer theme:oInputChatTheme
081f6321 messages.getTranscriptionModels qvoTranscriptionModel version:i
087fc5e7 bots.invokeWebViewCustomMethod qoDataJSON bot:oInputUser custom_method:s params:oDataJSON
08fc711d account.getAccountTTL qoAccountDaysTTL
093fa0bf smsjobs.updateSettings qB flags:# allow_international:0t
096a0e00 contacts.deleteContacts qoUpdates id:voInputUser
09c2dd95 messages.setBotPrecheckoutResults qB flags:# success:1t query_id:l error:0s
09e82039 photos.updateProfilePhoto qophotos.Photo flags:# fallback:0t bot:1oInputUser id:oInputPhoto
0a245dd3 channels.deactivateAllUsernames qB channel:oInputChannel
0a4314f5 messages.sendWebViewResultMessage qoWebViewMessageSent bot_query_id:s result:oInputBotInlineResult
0b0bf0da wallet.disableBackup qoWalletState flags:# password:0oInputCheckPasswordSRP new_public_key:1b proof:2oWalletOwnershipProof
0b290c69 channels.convertToGigagroup qoUpdates channel:oInputChannel
0b297e9b stories.togglePinnedToTop qB peer:oInputPeer id:vi
0be77b4a premium.getMyBoosts qopremium.MyBoosts
]],
[3] = [[

0d36bf79 auth.checkRecoveryPassword qB code:s
0d6b48f7 payments.getSuggestedStarRefBots qopayments.SuggestedStarRefBots flags:# order_by_revenue:0t order_by_date:1t peer:oInputPeer offset:s limit:i
0dae54f8 invokeWithApnsSecret qoX nonce:s secret:s query:q
0e7841f0 messages.reorderPinnedForumTopics qoUpdates flags:# force:0t peer:oInputPeer order:vi
0ecc2618 channels.toggleJoinRequest qoUpdates flags:# apply_to_invites:1t channel:oInputChannel enabled:B guard_bot:0oInputUser
0ecf6736 messages.getFeaturedEmojiStickers qomessages.FeaturedStickers hash:l
0edc39d0 smsjobs.isEligibleToJoin qosmsjobs.EligibilityToJoin
0f578105 account.getRecentEmojiStatuses qoaccount.EmojiStatuses hash:l
0f635e1b messages.getInlineGameHighScores qomessages.HighScores id:oInputBotInlineMessageID user_id:oInputUser
0f91b065 payments.exportInvoice qopayments.ExportedInvoice invoice_media:oInputMedia
]],
[4] = [[

1013fd9e contacts.deleteByPhones qB phones:vs
107e31a0 messages.searchSentMedia qomessages.Messages q:s filter:oMessagesFilter limit:i
10a698e8 smsjobs.getStatus qosmsjobs.Status
10cf3123 bots.setBotInfo qB flags:# bot:2oInputUser lang_code:s name:3s about:0s description:1s
10e6bd2c channels.checkUsername qB channel:oInputChannel username:s
10ea6184 messages.sendVote qoUpdates peer:oInputPeer msg_id:i options:vb
11aee065 wallet.tonConnectGetPending qowallet.TonConnectPending flags:# dapp_client_id:0s session_id:1l
11e831ee channels.getInactiveChannels qomessages.InactiveChats
124b1c00 stickers.renameStickerSet qomessages.StickerSet stickerset:oInputStickerSet title:s
12b3ad31 account.getNotifySettings qoPeerNotifySettings peer:oInputNotifyPeer
13005788 contacts.importContactToken qoUser token:s
1359f4e6 bots.canSendMessage qB bot:oInputUser
13704a7c messages.forwardMessages qoUpdates flags:# silent:5t background:6t with_my_score:8t drop_author:11t drop_media_captions:12t noforwards:14t allow_paid_floodskip:19t from_ephemeral:25t from_peer:oInputPeer id:vi random_id:vl to_peer:oInputPeer top_msg_id:9i reply_to:22oInputReplyTo schedule_date:10i schedule_repeat_period:24i send_as:13oInputPeer quick_reply_shortcut:17oInputQuickReplyShortcut effect:18l video_timestamp:20i allow_paid_stars:21l suggested_post:23oSuggestedPost
139f63fb contacts.updateContactNote qB id:oInputUser note:oTextWithEntities
]],
[5] = [[

14967978 messages.uploadMedia qoMessageMedia flags:# business_connection_id:0s peer:oInputPeer media:oInputMedia
1508b6af messages.getEmojiKeywordsDifference qoEmojiKeywordsDifference lang_code:s from_version:i
1513e7b0 payments.toggleStarGiftsPinnedToTop qB peer:oInputPeer stargift:voInputSavedStarGift
15ad9f64 messages.setInlineGameScore qB flags:# edit_message:0t force:1t id:oInputBotInlineMessageID user_id:oInputUser score:i
167fc0a1 channels.toggleAutotranslation qoUpdates channel:oInputChannel enabled:B
16fcc2cb messages.getAttachMenuBots qoAttachMenuBots hash:l
1720b4d8 messages.readPollVotes qomessages.AffectedHistory flags:# peer:oInputPeer top_msg_id:0i
175df251 messages.updatePinnedForumTopic qoUpdates peer:oInputPeer topic_id:i pinned:B
1782cbb1 aicompose.saveTone qB tone:oInputAiComposeTone unsave:B
17aeb75a bots.addPreviewMedia qoBotPreviewMedia bot:oInputUser lang_code:s media:oInputMedia
17d54f61 phone.receivedCall qB peer:oInputPhoneCall
]],
[6] = [[

18201aae account.clearRecentEmojiStatuses qB
182e6d6f account.getWebAuthorizations qoaccount.WebAuthorizations
18dd4e92 messages.acceptUrlAuth qoUrlAuthResult flags:# write_allowed:0t share_phone_number:3t peer:1oInputPeer msg_id:1i button_id:1i url:2s match_code:4s tonconnect_session:5oInputTonConnectOauthSession
18dea0ac messages.getAvailableReactions qomessages.AvailableReactions hash:i
19ba4a67 account.getPaidMessagesRevenue qoaccount.PaidMessagesRevenue flags:# parent_peer:0oInputPeer user_id:oInputUser
19bc4b6d messages.addPollAnswer qoUpdates peer:oInputPeer msg_id:i answer:oPollAnswer
19d8eb45 stories.report qoReportResult peer:oInputPeer id:vi option:b message:s
1a542004 messages.translateRichMessage qomessages.TranslatedRichMessage flags:# peer:0oInputPeer id:0vi text:1voInputRichMessage to_lang:s tone:2s
1ab21940 phone.getGroupCallStreamChannels qophone.GroupCallStreamChannels call:oInputGroupCall
1ad4a04a messages.updateDialogFilter qB flags:# id:i filter:0oDialogFilter
1ae373ac contacts.resetTopPeerRating qB category:oTopPeerCategory peer:oInputPeer
1b3faa88 account.sendConfirmPhoneCode qoauth.SentCode hash:s settings:oCodeSettings
1b4b627e feed.likePost qB peer:oInputPeer msg_id:i
1bbcf300 messages.getSearchCounters qvomessages.SearchCounter flags:# peer:oInputPeer saved_peer_id:2oInputPeer top_msg_id:0i filters:voMessagesFilter
1bf89d74 messages.sendMultiMedia qoUpdates flags:# silent:5t background:6t clear_draft:7t noforwards:14t update_stickersets_order:15t invert_media:16t allow_paid_floodskip:19t peer:oInputPeer reply_to:0oInputReplyTo multi_media:voInputSingleMedia schedule_date:10i send_as:13oInputPeer quick_reply_shortcut:17oInputQuickReplyShortcut effect:18l allow_paid_stars:21l
]],
[7] = [[

1c12babc payments.cancelStarGiftOnchainOffer qopayments.StarGiftOnchainOfferTx offer_msg_id:i
1c3db333 account.uploadTheme qoDocument flags:# file:oInputFile thumb:0oInputFile file_name:s mime_type:s
1c50d144 phone.leaveGroupCallPresentation qoUpdates call:oInputGroupCall
1c8bedf3 payments.getOnrampBaseCurrencies qvs provider:s crypto_currency:s
1ca6ac0a phone.editGroupCallTitle qoUpdates call:oInputGroupCall title:s
1cff7e08 messages.getSplitRanges qvoMessageRange
1d2652ee account.finishTakeoutSession qB flags:# success:0t
1db7effb messages.inviteUsersToBot qB bot:oInputUser users:voInputUser
1dbfeca0 phone.deleteGroupCallParticipantMessages qoUpdates flags:# report_spam:0t call:oInputGroupCall participant:oInputPeer
1dd840f5 messages.getEmojiStickerGroups qomessages.EmojiGroups hash:i
1df92984 invokeWithGooglePlayIntegrity qoX nonce:s token:s query:q
1e251c95 help.hidePromoData qB peer:oInputPeer
1e91fc99 messages.getSavedDialogs qomessages.SavedDialogs flags:# exclude_pinned:0t parent_peer:1oInputPeer offset_date:i offset_id:i offset_peer:oInputPeer limit:i hash:l
1e9646f1 feed.setChannelHidden qB channel:oInputChannel hidden:B
1edaaac2 account.setGlobalPrivacySettings qoGlobalPrivacySettings settings:oGlobalPrivacySettings
1f4a0e87 payments.createStarGiftCollection qoStarGiftCollection peer:oInputPeer title:s stargift:voInputSavedStarGift
]],
[8] = [[

2025e697 wallet.getProofChallenge qowallet.ProofChallenge
208de40b messages.getVoipModels qvoVoipModel version:i
21202222 messages.getDialogUnreadMarks qvoDialogPeer flags:# parent_peer:0oInputPeer
213853a3 bots.getAccessSettings qobots.AccessSettings bot:oInputUser
219c34e6 phone.toggleGroupCallStartSubscription qoUpdates call:oInputGroupCall subscribed:B
21a548f3 messages.getEmojiProfilePhotoGroups qomessages.EmojiGroups hash:i
21a61057 messages.appendTodoList qoUpdates peer:oInputPeer msg_id:i list:voTodoItem
22567115 channels.checkSearchPostsFlood qoSearchPostsFlood flags:# query:0s
227d824b payments.getSavedInfo qopayments.SavedInfo
]],
[9] = [[

2433dc92 payments.getStarsRevenueWithdrawalUrl qopayments.StarsRevenueWithdrawalUrl flags:# ton:0t peer:oInputPeer amount:1l password:oInputCheckPasswordSRP
2442485e account.setAccountTTL qB ttl:oAccountDaysTTL
2478d1cc payments.getPaymentReceipt qopayments.PaymentReceipt peer:oInputPeer msg_id:i
24e6818d upload.getWebFile qoupload.WebFile location:oInputWebFileLocation offset:i limit:i
25a71742 channels.getChannelRecommendations qomessages.Chats flags:# channel:0oInputChannel
25ae8f4a payments.refundStarsCharge qoUpdates user_id:oInputUser charge_id:s
25b3eac7 stories.getAlbums qostories.Albums peer:oInputPeer hash:l
269dc2c1 messages.requestWebView qoWebViewResult flags:# from_bot_menu:4t silent:5t compact:7t fullscreen:8t peer:oInputPeer bot:oInputUser url:1s start_param:3s theme_params:2oDataJSON platform:s reply_to:0oInputReplyTo send_as:13oInputPeer
269e9a49 messages.transcribeAudio qomessages.TranscribedAudio peer:oInputPeer msg_id:i
26cf8950 messages.getDhConfig qomessages.DhConfig version:i random_length:i
2714d86c account.checkUsername qB username:s
2757ba54 payments.getPremiumGiftCodeOptions qvoPremiumGiftCodeOption flags:# boost_peer:0oInputPeer
277add7e phone.saveCallDebug qB peer:oInputPhoneCall debug:oDataJSON
]],
[10] = [[

284b3639 stickers.checkShortName qB short_name:s
28e16cc8 stories.getStoriesViews qostories.StoryViews peer:oInputPeer id:vi
29a8962c contacts.blockFromReplies qoUpdates flags:# delete_message:0t delete_history:1t report_spam:2t msg_id:i
29b1c66a messages.searchStickers qomessages.FoundStickers flags:# emojis:0t q:s emoticon:s lang_code:vs offset:i limit:i hash:l
2a2a697c payments.saveStarGift qB flags:# unsave:0t stargift:oInputSavedStarGift
2a862092 messages.uploadImportedMedia qoMessageMedia peer:oInputPeer import_id:l file_name:s media:oInputMedia
2bf40ccc account.updateTheme qoTheme flags:# format:s theme:oInputTheme slug:0s title:1s document:2oInputDocument settings:3voInputThemeSettings
]],
[11] = [[

2c11c0d7 messages.searchCustomEmoji qoEmojiList emoticon:s hash:l
2c4ada50 stories.getPeerStories qostories.PeerStories peer:oInputPeer
2c63a72b stories.editStory qoUpdates flags:# peer:oInputPeer id:i media:0oInputMedia media_areas:3voMediaArea caption:1s entities:1voMessageEntity privacy_rules:2voInputPrivacyRule music:4oInputDocument
2c800be5 contacts.importContacts qocontacts.ImportedContacts contacts:voInputContact
2c85094c auth.finishFirebasePnvLogin qoauth.Authorization google_token:s
2ca51fd1 help.getTermsOfServiceUpdate qohelp.TermsOfServiceUpdate
2d0135b3 bots.deletePreviewMedia qB bot:oInputUser lang_code:s media:voInputMedia
2d01b9ef account.resetWebAuthorization qB hash:l
2d03522f payments.sendPaymentForm qopayments.PaymentResult flags:# form_id:l invoice:oInputInvoice requested_info_id:0s shipping_option_id:1s credentials:oInputPaymentCredentials tip_amount:2l
2db873a9 auth.importWebTokenAuthorization qoauth.Authorization api_id:i api_hash:s web_auth_token:s
2dca16b8 payments.getStarsTransactionsByID qopayments.StarsStatus flags:# ton:0t peer:oInputPeer id:voInputStarsTransaction
2e2e8734 contacts.block qB flags:# my_stories_from:0t id:oInputPeer
2e79d779 payments.getBankCardData qopayments.BankCardData number:s
2e7b4543 account.getCollectibleEmojiStatuses qoaccount.EmojiStatuses hash:l
2ec29951 payments.getOnrampAvailability qoOnrampAvailability flags:# provider:s crypto_currency:s base_currency:0s
2ecd56cd messages.getEmojiStatusGroups qomessages.EmojiGroups hash:i
2efe1722 phone.confirmCall qophone.PhoneCall peer:oInputPhoneCall g_a:b key_fingerprint:l protocol:oPhoneCallProtocol
2f98c3d5 messages.createForumTopic qoUpdates flags:# title_missing:4t peer:oInputPeer title:s icon_color:0i icon_emoji_id:3l random_id:l send_as:2oInputPeer
]],
[12] = [[

30eb63f0 stories.canSendStory qostories.CanSendStoryCount peer:oInputPeer
316ce548 account.setReactionsNotifySettings qoReactionsNotifySettings settings:oReactionsNotifySettings
31813cd8 bots.editAccessSettings qB flags:# restricted:0t bot:oInputUser add_users:1voInputUser
31a2a35e bots.requestWebViewButton qobots.RequestedButton user_id:oInputUser button:oKeyboardButton
31c1c44f messages.getMessageReadParticipants qvoReadParticipantDate peer:oInputPeer msg_id:i
321d6b4f wallet.stake qowallet.StakingPrepared flags:# stake_all:0t amount:l
327a30cb messages.saveGif qB id:oInputDocument unsave:B
32d439a4 messages.sendEncryptedService qomessages.SentEncryptedMessage peer:oInputEncryptedChat random_id:l data:b
338bcf1c wallet.tonConnectRegisterKey qowallet.TonConnectChallenge session_id:l client_id:s
33b8e5eb feed.getForYou qofeed.ForYouFeed flags:# refresh:1t query:0s limit:i
33ddf480 channels.getAdminLog qochannels.AdminLogResults flags:# channel:oInputChannel q:s events_filter:0oChannelAdminLogEventsFilter admins:1voInputUser max_id:l min_id:l limit:i
]],
[13] = [[

34090c3b messages.initHistoryImport qomessages.HistoryImport peer:oInputPeer file:oInputFile media_count:i
34fdc5c3 messages.getBotApp qomessages.BotApp app:oInputBotApp hash:l
3501c08a bots.addUsername qB bot:oInputUser username:s
3514b3de channels.updateUsername qB channel:oInputChannel username:s
35436bbc messages.declineUrlAuth qB url:s
35705b8a messages.searchStickerSets qomessages.FoundStickerSets flags:# exclude_featured:0t q:s hash:l
3583fcb1 channels.setMainProfileTab qB channel:oInputChannel tab:oProfileTab
35a0e062 messages.getEmojiKeywords qoEmojiKeywordsDifference lang_code:s
35a7c6ca contacts.importNoPaidMessagesToken qoUser user_id:oInputUser token:s
35a9e0d5 account.getChannelRestrictedStatusEmojis qoEmojiList hash:l
35ddd674 messages.editChatPhoto qoUpdates chat_id:l photo:oInputChatPhoto
35ff9572 bots.editProfileWidgetData qB flags:# cache_time:0i public_data:s
3637e05b messages.getSavedReactionTags qomessages.SavedReactionTags flags:# peer:0oInputPeer hash:l
365275f2 invokeWithMessagesRange qoX range:oMessageRange query:q
367544db channels.deleteParticipantHistory qomessages.AffectedHistory channel:oInputChannel participant:oInputPeer
36a73f77 messages.readMessageContents qomessages.AffectedMessages id:vi
36e5bf4d messages.readMentions qomessages.AffectedHistory flags:# peer:oInputPeer top_msg_id:0i
37096c70 auth.recoverPassword qoauth.Authorization flags:# code:s new_settings:0oaccount.PasswordInputSettings
37148dbb payments.getPaymentForm qopayments.PaymentForm flags:# invoice:oInputInvoice theme_params:0oDataJSON
374fef40 stats.getStoryStats qostats.StoryStats flags:# dark:0t peer:oInputPeer id:i
]],
[14] = [[

38df3532 account.updateDeviceLocked qB period:i
3920e6ef messages.getAdminsWithInvites qomessages.ChatAdminsWithInvites peer:oInputPeer
392718f8 messages.saveRecentSticker qB flags:# attached:0t id:oInputDocument unsave:B
39461db2 messages.getRecentReactions qomessages.Reactions limit:i hash:l
395f69da upload.getCdnFile qoupload.CdnFile file_token:b offset:l limit:i
39854d1f premium.getUserBoosts qopremium.BoostsList peer:oInputPeer user_id:oInputUser
3a5869ec account.getTheme qoTheme format:s theme:oInputTheme
3b1adf37 messages.reorderPinnedDialogs qB flags:# force:0t folder_id:i order:voInputDialogPeer
3b7d0ea6 messages.getFutureChatCreatorAfterLeave qoUser peer:oInputPeer
3bd2b4a0 phone.acceptCall qophone.PhoneCall peer:oInputPhoneCall g_b:b protocol:oPhoneCallProtocol
]],
[15] = [[

3c479971 phone.declineConferenceCallInvite qoUpdates msg_id:i
3cc04740 messages.deleteQuickReplyShortcut qB shortcut_id:i
3cd930b7 channels.setEmojiStickers qB channel:oInputChannel stickerset:oInputStickerSet
3cdaf8aa payments.deleteStarGift qB stargift:oInputSavedStarGift
3d8de0f9 bots.resetBotCommands qB scope:oBotCommandScope lang_code:s
3dbc0415 messages.acceptEncryption qoEncryptedChat peer:oInputEncryptedChat g_b:b key_fingerprint:l
3dc0f114 help.getRecentMeUrls qohelp.RecentMeUrls referer:s
3dc4b4f0 invokeAfterMsgs qoX msg_ids:vl query:q
3dea5b03 account.saveRingtone qoaccount.SavedRingtone id:oInputDocument unsave:B
3e0bdd7c account.updateUsername qoUser username:s
3eadb1bb messages.checkChatInvite qoChatInvite hash:s
3f3e00dc payments.getOnrampProviders qvoOnrampProviderInfo flags:# crypto_currency:0s
3f64c076 messages.reportReaction qB peer:oInputPeer id:i reaction_peer:oInputPeer
3fa464c8 ephemeral.getCallbackAnswer qomessages.BotCallbackAnswer flags:# peer:oInputPeer id:i data:1b
3fedc75f help.getDeepLinkInfo qohelp.DeepLinkInfo path:s
]],
[16] = [[

40582bb2 channels.setDiscussionGroup qB broadcast:oInputChannel group:oInputChannel
4067c5e6 messages.reportReadMetrics qB peer:oInputPeer metrics:voInputMessageReadMetric
40f48462 account.changeAuthorizationSettings qB flags:# confirmed:3t hash:l encrypted_requests_disabled:0B call_requests_disabled:1B
41248786 phone.saveCallLog qB peer:oInputPhoneCall file:oInputFile
413a3e73 messages.requestSimpleWebView qoWebViewResult flags:# from_switch_webview:1t from_side_menu:2t compact:7t fullscreen:8t bot:oInputUser url:3s start_param:4s theme_params:0oDataJSON platform:s
4167add1 phone.saveDefaultSendAs qB call:oInputGroupCall send_as:oInputPeer
416cb50c channels.joinChannel qomessages.ChatInviteJoinResult flags:# for_news:0t channel:oInputChannel
418d549c channels.toggleSignatures qoUpdates flags:# signatures_enabled:0t profiles_enabled:1t channel:oInputChannel
41c10fff chatlists.checkChatlistInvite qochatlists.ChatlistInvite slug:s
423ab3ad bots.getPreviewInfo qobots.PreviewInfo bot:oInputUser lang_code:s
429547e8 account.initPasskeyRegistration qoaccount.PasskeyRegistrationOptions
42c6978f langpack.getLanguages qvoLangPackLanguage lang_pack:s
42ff96ed phone.requestCall qophone.PhoneCall flags:# video:0t user_id:oInputUser random_id:i g_a_hash:b protocol:oPhoneCallProtocol
43286cf2 messages.getUnreadPollVotes qomessages.Messages flags:# peer:oInputPeer top_msg_id:0i offset_id:i add_offset:i limit:i max_id:i min_id:i
435885b5 messages.togglePaidReactionPrivacy qB peer:oInputPeer msg_id:i private:oPaidReactionPrivacy
4365af6b payments.getUniqueStarGiftValueInfo qopayments.UniqueStarGiftValueInfo slug:s
43fe19f3 messages.checkHistoryImport qomessages.HistoryImportParsed import_head:s
]],
[17] = [[

449e0b51 account.getTmpPassword qoaccount.TmpPassword password:oInputCheckPasswordSRP period:i
44fa7a15 messages.sendEncrypted qomessages.SentEncryptedMessage flags:# silent:0t peer:oInputEncryptedChat random_id:l data:b
4500c525 wallet.enableBackup qoWalletState flags:# parts:vb new_public_key:1b proof:2oWalletOwnershipProof
4504d54f bots.setBotMenuButton qB user_id:oInputUser button:oBotMenuButton
461b3f48 messages.getMessageReactionsList qomessages.MessageReactionsList flags:# peer:oInputPeer id:i reaction:0oReaction offset:1s limit:i
4696459a stickers.replaceSticker qomessages.StickerSet sticker:oInputDocument new_sticker:oInputStickerSetItem
472455aa messages.getPaidReactionPrivacy qoUpdates
]],
[18] = [[

48cdc6d8 phone.createGroupCall qoUpdates flags:# rtmp_stream:2t peer:oInputPeer random_id:i title:0s schedule_date:1i
490dada1 auth.cancelWebTokenAuthorization qB web_auth_token:s
49b30240 help.getTimezonesList qohelp.TimezonesList hash:i
4aa5f0fe payments.displayStarGift qB flags:# peer:0oInputPeer slug:s
4aa83913 aicompose.createTone qoAiComposeTone flags:# display_author:0t emoji_id:l title:s prompt:s
4b00e066 account.updateBusinessWorkHours qB flags:# business_work_hours:0oBusinessWorkHours
4b0c8c0f messages.reportEncryptedSpam qB peer:oInputEncryptedChat
4b12327b channels.updatePaidMessagesPrice qoUpdates flags:# broadcast_messages_allowed:0t channel:oInputChannel send_paid_messages_stars:l
]],
[19] = [[

4c9409f6 account.declinePasswordReset qB
4d392343 help.getInviteText qohelp.InviteText
4d70175c feed.dislikePost qB peer:oInputPeer msg_id:i
4dafc503 stickers.suggestShortName qostickers.SuggestedShortName title:s
4dc5085f messages.deleteSavedHistory qomessages.AffectedHistory flags:# parent_peer:0oInputPeer peer:oInputPeer max_id:i min_date:2i max_date:3i
4dd3a7f6 account.verifyPhone qB phone_number:s phone_code_hash:s phone_code:s
4e8a6aad account.getSimBindState qoUpdates
4e9963b2 messages.getEmojiKeywordsLanguages qvoEmojiLanguage lang_codes:vs
4ea4c80f account.getConnectedBots qoaccount.ConnectedBots
4ea9b3bf payments.getStarsStatus qopayments.StarsStatus flags:# ton:0t peer:oInputPeer
4f1ebf24 smsjobs.finishJob qB flags:# job_id:s error:0s
4f47a016 messages.setDefaultReaction qB reaction:oReaction
4facb138 messages.hidePeerSettingsBar qB peer:oInputPeer
4fdc5ea7 payments.canPurchaseStore qB purpose:oInputStorePaymentPurpose
4fddbee7 payments.updateStarGiftCollection qoStarGiftCollection flags:# peer:oInputPeer collection_id:i title:0s delete_stargift:1voInputSavedStarGift add_stargift:2voInputSavedStarGift order:3voInputSavedStarGift
]],
[20] = [[

500377f9 phone.leaveGroupCall qoUpdates call:oInputGroupCall source:i
50077589 bots.checkDownloadFileParams qB bot:oInputUser file_name:s url:s
501569cf messages.getRichMessage qomessages.Messages peer:oInputPeer id:i
5057c497 messages.uploadEncryptedFile qoEncryptedFile peer:oInputEncryptedChat file:oInputEncryptedFile
50f24105 channels.toggleUsername qB channel:oInputChannel username:s active:B
514e999d messages.getInlineBotResults qomessages.BotResults flags:# bot:oInputUser peer:oInputPeer geo_point:0oInputGeoPoint query:s offset:s
518ad0b7 auth.initPasskeyLogin qoauth.PasskeyLoginOptions api_id:i api_hash:s
52029342 help.getCdnConfig qoCdnConfig
522d5a7d help.getAppUpdate qohelp.AppUpdate source:s
5275dfdd wallet.getUserAddresses qowallet.UserAddresses flags:# force:0t id:voInputUser addresses:vs
53577479 account.getNotifyExceptions qoUpdates flags:# compare_sound:1t compare_stories:2t peer:0oInputNotifyPeer
53618bce messages.requestAppWebView qoWebViewResult flags:# write_allowed:0t compact:7t fullscreen:8t peer:oInputPeer app:oInputBotApp start_param:1s theme_params:2oDataJSON platform:s
53bc0020 account.deleteAutoSaveExceptions qB
]],
[21] = [[

5492e5ee account.resolveBusinessChatLink qoaccount.ResolvedBusinessChatLinks slug:s
55451fa9 phone.getCallConfig qoDataJSON
5559481d messages.sendEncryptedFile qomessages.SentEncryptedMessage flags:# silent:0t peer:oInputEncryptedChat random_id:l data:b file:oInputEncryptedFile
55a5bb66 messages.receivedQueue qvl max_qts:i
55b41fd6 account.registerPasskey qoPasskey credential:oInputPasskeyCredential
55fb0996 messages.getPersonalChannelHistory qomessages.Messages user_id:oInputUser limit:i max_id:i min_id:i hash:l
56655768 account.getWebBrowserSettings qoaccount.WebBrowserSettings hash:l
566decd0 channels.editTitle qoUpdates channel:oInputChannel title:s
5680e342 phone.startScheduledGroupCall qoUpdates call:oInputGroupCall
56987bd5 messages.deleteRevokedExportedChatInvites qB peer:oInputPeer admin_id:oInputUser
56da0b3f account.getAutoDownloadSettings qoaccount.AutoDownloadSettings
56e59f9c auth.checkPaidAuth qoauth.SentCode phone_number:s phone_code_hash:s form_id:l
570d6f6f messages.getWebPagePreview qomessages.WebPagePreview flags:# message:s entities:3voMessageEntity
5717e709 payments.withdrawStarsRevenueToWallet qB flags:# ton:0t peer:oInputPeer amount:1l tmp_password:b
575e1f8c phone.saveDefaultGroupCallJoinAs qB peer:oInputPeer join_as:oInputPeer
5774ca74 stories.getStoriesByID qostories.Stories peer:oInputPeer id:vi
57bbd166 stories.activateStealthMode qoUpdates flags:# past:0t future:1t
57f17692 messages.getArchivedStickers qomessages.ArchivedStickers flags:# masks:0t emojis:1t offset_id:l limit:i
]],
[22] = [[

5821a5dc stories.getPinnedStories qostories.Stories peer:oInputPeer offset_id:i limit:i
5869a553 payments.getConnectedStarRefBots qopayments.ConnectedStarRefBots flags:# peer:oInputPeer offset_date:2i offset_link:2s limit:i
58bbcb50 messages.sendPaidReaction qoUpdates flags:# peer:oInputPeer msg_id:i count:i random_id:l private:0oPaidReactionPrivacy
58d6b376 account.toggleUsername qB username:s active:B
58e63f6d channels.editLocation qB channel:oInputChannel geo_point:oInputGeoPoint address:s
59ae2b16 messages.deleteScheduledMessages qoUpdates peer:oInputPeer id:vi
59ead627 phone.setCallRating qoUpdates flags:# user_initiative:0t peer:oInputPhoneCall rating:i comment:s
5a1186a6 payments.declineStarGiftOnchainOffer qoUpdates offer_msg_id:i
5a6d7395 messages.reportMessagesDelivery qB flags:# push:0t peer:oInputPeer id:vi
5af4c73a phone.getGroupCallStreamRtmpUrl qophone.GroupCallStreamRtmpUrl flags:# live_story:0t peer:oInputPeer revoke:B
5b118126 messages.readFeaturedStickers qB id:vl
5bd0ee50 messages.deleteChat qB chat_id:l
]],
[23] = [[

5c003cef messages.editQuickReplyShortcut qB shortcut_id:i shortcut:s
5c550579 messages.getBotWidgetQueryAnswer qomessages.BotWidgetQueryAnswer peer:oInputPeer msg_id:i query_type:oWidgetQueryType data:b
5c76a369 payments.buyStarGiftOnchain qopayments.StarGiftOnchainSalePayload flags:# show_name:2t slug:s expected_amount:l peer:0oInputPeer message:1oTextWithEntities
5c9ff4d6 payments.getStarGiftAuctionState qopayments.StarGiftAuctionState auction:oInputStarGiftAuction version:i
5cf09635 messages.getSavedGifs qomessages.SavedGifs hash:l
5d9939c0 aicompose.setChatStyle qB flags:# peer:oInputPeer style:0oInputAiComposeStyle
5dc60f03 messages.checkHistoryImportPeer qomessages.CheckedHistoryImportPeer peer:oInputPeer
5dee78b0 account.setMainProfileTab qB tab:oProfileTab
5e437ed9 account.disablePeerConnectedBot qB peer:oInputPeer
5e5259b6 stories.updateAlbum qoStoryAlbum flags:# peer:oInputPeer album_id:i title:0s delete_stories:1vi add_stories:2vi order:3vi
5f150144 stats.getMessagePublicForwards qostats.PublicForwards channel:oInputChannel msg_id:i offset:s limit:i
5f2178c3 account.confirmPhone qB phone_code_hash:s phone_code:s
5ff58f20 payments.launchPrepaidGiveaway qoUpdates peer:oInputPeer giveaway_id:l purpose:oInputStorePaymentPurpose
]],
[24] = [[

60073674 account.deleteBusinessChatLink qB slug:s
60297dec messages.updateSavedReactionTag qB flags:# reaction:oReaction title:0s
60331907 messages.reorderQuickReplies qB order:vi
60eaefa1 payments.toggleChatStarGiftNotifications qB flags:# enabled:0t peer:oInputPeer
60ed4229 account.toggleWebBrowserSettingsException qoUpdates flags:# delete:1t open_external_browser:0B url:s
60f67660 premium.getBoostsList qopremium.BoostsList flags:# gifts:0t peer:oInputPeer offset:s limit:i
6126a43c messages.searchGlobal qomessages.Messages flags:# broadcasts_only:1t groups_only:2t users_only:3t folder_id:0i community:4oInputChannel q:s filter:oMessagesFilter min_date:i max_date:i offset_rate:i offset_peer:oInputPeer offset_id:i limit:i
61e3f854 help.getAppConfig qohelp.AppConfig hash:i
621d5fa0 stats.loadAsyncGraph qoStatsGraph flags:# token:s x:0l
6396ce2b messages.editInlineBotMessageWidgetData qB flags:# id:oInputBotInlineMessageID public_data:0s chat_data:1s
]],
[25] = [[

640f82b8 messages.getMaskStickers qomessages.AllStickers hash:l
644f15c0 auth.initFirebasePnvLogin qoauth.FirebasePnvIntent flags:# except_ids:0vl api_id:i api_hash:s
646e1097 account.toggleConnectedBotPaused qB peer:oInputPeer paused:B
64780b14 messages.getFeaturedStickers qomessages.FeaturedStickers hash:l
652e4400 account.createTheme qoTheme flags:# slug:s title:s document:2oInputDocument settings:3voInputThemeSettings
653db63d chatlists.editExportedInvite qoExportedChatlistInvite flags:# chatlist:oInputChatlist slug:s title:1s peers:2voInputPeer
658b7188 messages.getDefaultHistoryTTL qoDefaultHistoryTTL
65ad71dc account.getMultiWallPapers qvoWallPaper wallpapers:voInputWallPaper
66a08c7e account.updateConnectedBot qoUpdates flags:# deleted:1t rights:0oBusinessBotRights bot:oInputUser recipients:oInputBusinessBotRecipients
66b57b41 wallet.tonConnectClaimRequest qB flags:# declined:1t session_id:l msg_id:i app_request_id:s challenge_answer:0b
66b91b70 help.editUserInfo qohelp.UserInfo user_id:oInputUser message:s entities:voMessageEntity
66cdafc4 account.updateBusinessGreetingMessage qB flags:# message:0oInputBusinessGreetingMessage
66e486fb chatlists.hideChatlistUpdates qB chatlist:oInputChatlist
67a3ff2c auth.importBotAuthorization qoauth.Authorization flags:i api_id:i api_hash:s bot_auth_token:s
67ed1f68 account.confirmBotConnection qB bot_id:oInputUser
]],
[26] = [[

682d2594 account.resetWebAuthorizations qB
6847d0ab folders.editPeerFolders qoUpdates folder_peers:voInputFolderPeer
684d214e account.updateColor qB flags:# for_profile:1t color:2oPeerColor
68f3e4eb channels.toggleAntiSpam qoUpdates channel:oInputChannel enabled:B
691f4360 wallet.getExistingWaltBalance qowallet.ExistingBalance
698a9b1a messages.setShareTheme qB peer:oInputPeer theme:oShareTheme
69da4557 payments.getStarsTransactions qopayments.StarsStatus flags:# inbound:0t outbound:1t ascending:2t ton:4t subscription_id:3s peer:oInputPeer offset:s limit:i
69f59d69 messages.toggleBotInAttachMenu qB flags:# write_allowed:0t bot:oInputUser enabled:B
6a0d3206 account.unregisterDevice qB token_type:i token:s other_uids:vl
6a3f8d65 messages.getAllDrafts qoUpdates
6a596502 langpack.getLanguage qoLangPackLanguage lang_pack:s lang_code:s
6a6e7854 channels.toggleParticipantsHidden qoUpdates channel:oInputChannel enabled:B
6aa3f6bd messages.getSearchResultsCalendar qomessages.SearchResultsCalendar flags:# peer:oInputPeer saved_peer_id:2oInputPeer filter:oMessagesFilter offset_id:i offset_date:i
6b7da746 premium.applyBoost qopremium.MyBoosts flags:# slots:0vi peer:oInputPeer
6ba2cbec payments.getStarGiftAuctionAcquiredGifts qopayments.StarGiftAuctionAcquiredGifts gift_id:l
]],
[27] = [[

6c5a5b37 account.saveWallPaper qB wallpaper:oInputWallPaper unsave:B settings:oWallPaperSettings
6c5cf2a7 messages.sendBotRequestedPeer qoUpdates flags:# peer:oInputPeer msg_id:0i webapp_req_id:1s button_id:i requested_peers:voInputPeer
6c750de1 messages.sendQuickReplyMessages qoUpdates peer:oInputPeer shortcut_id:i id:vi random_id:vl
6d038b58 payments.getStarGiftUpgradeAttributes qopayments.StarGiftUpgradeAttributes gift_id:l
6d2df2ad payments.getResaleStarGiftsMerged qopayments.ResaleStarGifts flags:# sort_by_price:1t sort_by_num:2t sort_desc:4t stars_only:5t ton_only:6t attributes_hash:0l gift_ids:vl attributes:3voStarGiftAttributeId query:7s offset:s limit:i
6dbb3e3e account.confirmSimBind qoUpdates flags:# phone_code_hash:s phone_code:s sim:0oInputSimInfo
6dfa0622 payments.botCancelStarsSubscription qB flags:# restore:0t user_id:oInputUser charge_id:s
6e2be050 messages.getOnlines qoChatOnlines peer:oInputPeer
6f02f748 help.saveAppLog qB events:voInputAppEvent
6f636302 phone.getGroupCallStars qophone.GroupCallStars call:oInputGroupCall
6f6f9c96 messages.getSavedDialogsByID qomessages.SavedDialogs flags:# parent_peer:1oInputPeer ids:voInputPeer
6f70dde1 account.getBusinessChatLinks qoaccount.BusinessChatLinks
6fc53181 messages.getWidgetPublicData qomessages.WidgetPublicData peer:oInputPeer msg_id:i hash:l
]],
[28] = [[

702a40e0 messages.getRecentLocations qomessages.Messages peer:oInputPeer limit:i hash:l
70c32edb account.changePhone qoUser phone_number:s phone_code_hash:s phone_code:s
719c5c5e chatlists.deleteExportedInvite qB chatlist:oInputChatlist slug:s
7206e458 account.getThemes qoaccount.Themes format:s hash:l
72a0d773 bots.getProfileWidgetPublicData qomessages.WidgetPublicData bot:oInputUser hash:l
734f9721 ephemeral.deleteAllWelcomeMessages qB peer:oInputPeer
735787a8 help.getCountriesList qohelp.CountriesList lang_code:s hash:i
73665bc2 account.getSecureValue qvoSecureValue types:voSecureValueType
736dcfea communities.togglePeerLink qB flags:# visible:0t hidden:1t deleted:2t community:oInputChannel peer:oInputPeer
73746f5c messages.getExportedChatInvite qomessages.ExportedChatInvite peer:oInputPeer link:s
73783ffd messages.editChatTitle qoUpdates chat_id:l title:s
]],
[29] = [[

742df0a1 wallet.getGaslessInfo qoUpdates
7488ce5b messages.getEmojiGroups qomessages.EmojiGroups hash:i
74bf076b payments.convertStarGift qB stargift:oInputSavedStarGift
74fae13a chatlists.leaveChatlist qoUpdates chatlist:oInputChatlist peers:voInputPeer
7573a4e9 users.getSavedMusicByID qousers.SavedMusic id:oInputUser documents:voInputDocument
76a86270 account.getBotBusinessConnection qoUpdates connection_id:s
76f36233 account.saveAutoDownloadSettings qB flags:# low:0t high:1t settings:oAutoDownloadSettings
77216192 messages.getAttachMenuBot qoAttachMenuBotsBot bot:oInputUser
7727a7d5 account.getChannelDefaultEmojiStatuses qoaccount.EmojiStatuses hash:l
775d7244 wallet.tonConnectNextEventId qoTonConnectNextEventId session_id:l
778b5ab3 bots.updateStarRefProgram qoStarRefProgram flags:# bot:oInputUser commission_permille:i duration_months:0i
778d902f smsjobs.getSmsJob qoSmsJob job_id:s
77ced9d0 channels.getParticipants qochannels.ChannelParticipants channel:oInputChannel filter:oChannelParticipantsFilter offset:i limit:i hash:l
]],
[30] = [[

78337739 messages.reorderStickerSets qB flags:# masks:0t emojis:1t order:vl
783f6b56 auth.firebasePnvSignUp qoauth.Authorization flags:# no_joined_notifications:0t first_name:s last_name:s
78499170 stories.getPeerMaxIDs qvoRecentStory id:voInputPeer
78515775 account.updateProfile qoUser flags:# first_name:0s last_name:1s about:2s
788464e1 bots.setBotBroadcastDefaultAdminRights qB admin_rights:oChatAdminRights
788d7fe3 users.getSavedMusic qousers.SavedMusic id:oInputUser offset:i limit:i hash:l
791451ed messages.setEncryptedTyping qB peer:oInputEncryptedChat typing:B
7998c914 payments.sendStarsForm qopayments.PaymentResult form_id:l invoice:oInputInvoice
7a5fa236 payments.getResaleStarGifts qopayments.ResaleStarGifts flags:# sort_by_price:1t sort_by_num:2t for_craft:4t stars_only:5t ton_only:6t fragment_only:7t attributes_hash:0l gift_id:l attributes:3voStarGiftAttributeId offset:s limit:i
7a777135 phone.discardGroupCall qoUpdates call:oInputGroupCall
7a7f2a15 account.resendPasswordEmail qB
7adc669d contacts.getContactIDs qvi hash:l
7b393160 phone.inviteToGroupCall qoUpdates call:oInputGroupCall users:voInputUser
7b8def20 stories.exportStoryLink qoExportedStoryLink peer:oInputPeer id:i
]],
[31] = [[

7c2557c4 stories.toggleAllStoriesHidden qB hidden:B
7cc0c0ca bots.setBotSettings qoUser flags:# bot:0oInputUser inline_mode:1B inline_placeholder:2s inline_geo:3B inline_feedback:4i nochats:5B chat_history:6B business:7B can_manage_bots:8B guestchat:9B guard:10B forum_view:11B forum_can_manage_topics:12B forum_sidebar:13B bot_to_bot_communication_mode:14B callback_mode:15s
7d0444bb phone.createConferenceCall qoUpdates flags:# muted:0t video_stopped:2t join:3t random_id:i public_key:3z block:3b params:3oDataJSON
7e58ee9c messages.clearAllDrafts qB
7e960193 auth.resetLoginEmail qoauth.SentCode phone_number:s phone_code_hash:s
7ed094a1 messages.getOldFeaturedStickers qomessages.FeaturedStickers offset:i limit:i hash:l
7ed23c57 stories.getStoryViewsList qostories.StoryViewsList flags:# just_contacts:0t reactions_first:2t forwards_first:3t peer:oInputPeer q:1s id:i offset:s limit:i
7ed5348a payments.connectStarRefBot qopayments.ConnectedStarRefBots peer:oInputPeer bot:oInputUser
7f18176a payments.transferStarGift qoUpdates stargift:oInputSavedStarGift to_id:oInputPeer
7f1d072f messages.rateTranscribedAudio qB peer:oInputPeer msg_id:i transcription_id:l good:B
7f4b690a messages.readEncryptedHistory qB peer:oInputEncryptedChat max_date:i
7fd736b2 stories.sendReaction qoUpdates flags:# add_to_recent:0t peer:oInputPeer story_id:i reaction:oReaction
7fe7e815 messages.hideChatJoinRequest qoUpdates flags:# approved:0t peer:oInputPeer user_id:oInputUser
]],
[32] = [[

80e851fd payments.getOnrampLimits qoOnrampLimits flags:# provider:s crypto_currency:s base_currency:s payment_method:0s
80ed747d payments.assignAppStoreTransaction qoUpdates receipt:b purpose:oInputStorePaymentPurpose
8107455c messages.toggleSuggestedPostApproval qoUpdates flags:# reject:1t peer:oInputPeer msg_id:i schedule_date:0i reject_comment:2s
811ceab6 wallet.getTransactionsByIDs qowallet.Transactions id:vs
82574ae5 account.sendChangePhoneCode qoauth.SentCode phone_number:s settings:oCodeSettings
82f1e39f contacts.getSaved qvoSavedContact
831a83a2 account.uploadRingtone qoDocument file:oInputFile file_name:s mime_type:s
8341ecc0 channels.getLeftChannels qomessages.Chats offset:i
83c586ae contacts.exportNoPaidMessagesToken qoExportedNoPaidMessagesToken flags:# revoke:0t temporary:1t
]],
[33] = [[

8472478e chatlists.exportChatlistInvite qochatlists.ExportedChatlistInvite chatlist:oInputChatlist title:s peers:voInputPeer
84be5b93 account.updateNotifySettings qB peer:oInputNotifyPeer settings:oInputPeerNotifySettings
84c1fd4e channels.deleteMessages qomessages.AffectedMessages channel:oInputChannel id:vi
84f80814 messages.getExtendedMedia qoUpdates peer:oInputPeer id:vi
8514bdda contacts.toggleTopPeers qB enabled:B
8525606f bots.editPreviewMedia qoBotPreviewMedia bot:oInputUser lang_code:s media:oInputMedia new_media:oInputMedia
8535fbd9 stories.reorderAlbums qB peer:oInputPeer order:vi
85748074 bots.getProfileWidgetQueryAnswer qomessages.BotWidgetQueryAnswer bot:oInputUser query_type:oWidgetQueryType data:b
857ebdb8 messages.getPreparedInlineMessage qomessages.PreparedInlineMessage bot:oInputUser id:s
864b2581 messages.setChatAvailableReactions qoUpdates flags:# peer:oInputPeer available_reactions:oChatReactions reactions_limit:0i paid_enabled:1B
8653febe stickers.addStickerToSet qomessages.StickerSet stickerset:oInputStickerSet sticker:oInputStickerSetItem
86a0765d account.deleteWebBrowserSettingsExceptions qoaccount.WebBrowserSettings
8704f2bf ephemeral.reportMessage qoReportResult peer:oInputPeer id:i option:b message:s
87704394 stickers.deleteStickerSet qB stickerset:oInputStickerSet
879537f1 contacts.resetSaved qB
87af16d4 feed.getSponsoredMessages qomessages.SponsoredMessages flags:# for_you:0t
87cf7f2f photos.deletePhotos qvl id:voInputPhoto
]],
[34] = [[

8851e68e account.createBusinessChatLink qoBusinessChatLink link:oInputBusinessChatLink
89419521 chatlists.getChatlistUpdates qochatlists.ChatlistUpdates chatlist:oInputChatlist
894cc99c messages.requestUrlAuth qoUrlAuthResult flags:# peer:1oInputPeer msg_id:1i button_id:1i url:2s in_app_origin:3s
8999602d messages.clearRecentStickers qB flags:# attached:0t
899fe31d account.saveSecureValue qoSecureValue value:oInputSecureValue secure_secret_id:l
8af94344 contacts.resolvePhone qocontacts.ResolvedPeer phone:s
8b716587 messages.reorderPinnedSavedDialogs qB flags:# force:0t order:voInputDialogPeer
8b9b4dae account.getContentSettings qoaccount.ContentSettings
8bba90e6 messages.getMessagesReactions qoUpdates peer:oInputPeer id:vi
]],
[35] = [[

8c12f3a4 wallet.getNfts qowallet.NftItems offset:s limit:i
8c3410af account.editBusinessChatLink qoBusinessChatLink slug:s link:oInputBusinessChatLink
8c4bfe5d messages.getOutboxReadDate qoOutboxReadDate peer:oInputPeer msg_id:i
8c5006f8 messages.markDialogUnread qB flags:# unread:0t parent_peer:1oInputPeer peer:oInputDialogPeer
8c8219a8 communities.togglePeerLinkRequestApproval qB flags:# reject:0t community:oInputChannel peer:oInputPeer
8ca60525 phone.deleteConferenceCallParticipants qoUpdates flags:# only_left:0t kick:1t call:oInputGroupCall ids:vl block:b
8d3456d0 stories.deleteAlbum qB peer:oInputPeer album_id:i
8d7ae6af messages.composeRichMessageWithAI qomessages.ComposedRichMessageWithAI flags:# proofread:0t emojify:3t text:4oInputRichMessage translate_to_lang:1s tone:2oInputAiComposeTone
8d7bdd61 toncenter.performApiRequest qotoncenter.ApiResponse flags:# post:0t endpoint:s query:1s payload:2s
8d9692a3 messages.getWebPage qomessages.WebPage url:s hash:i
8e39261e auth.requestFirebaseSms qB flags:# phone_number:s phone_code_hash:s safety_net_token:0s play_integrity_token:2s ios_push_secret:1s
8e48a188 auth.dropTempAuthKeys qB except_auth_keys:vl
8e51b4c1 payments.checkGiftCode qopayments.CheckedGiftCode slug:s
8ef3eab0 account.initTakeoutSession qoaccount.Takeout flags:# contacts:0t message_users:1t message_chats:2t message_megagroups:3t message_channels:4t files:5t file_max_size:5l
8ef8ecc0 messages.setGameScore qoUpdates flags:# edit_message:0t force:1t peer:oInputPeer id:i user_id:oInputUser score:i
8f9e6898 stories.sendStory qoUpdates flags:# pinned:2t noforwards:4t fwd_modified:7t peer:oInputPeer media:oInputMedia media_areas:5voMediaArea caption:0s entities:1voMessageEntity privacy_rules:voInputPrivacyRule random_id:l period:3i fwd_from_id:6oInputPeer fwd_from_story:6i albums:8vi music:9oInputDocument
8fb53057 phone.joinGroupCall qoUpdates flags:# muted:0t video_stopped:2t call:oInputGroupCall join_as:oInputPeer invite_hash:1s public_key:3z block:3b params:oDataJSON
8fb86b41 payments.sendStarGiftOffer qoUpdates flags:# peer:oInputPeer slug:s price:oStarsAmount duration:i random_id:l allow_paid_stars:0l
8fc93f87 account.requestSimBind qoauth.SentCode settings:oCodeSettings
8fdf1920 account.confirmPasswordEmail qB code:s
8ffacae1 messages.setChatWallPaper qoUpdates flags:# for_both:3t revert:4t peer:oInputPeer wallpaper:0oInputWallPaper settings:2oWallPaperSettings id:1i
]],
[36] = [[

9021ab67 stickers.createStickerSet qomessages.StickerSet flags:# masks:0t emojis:5t text_color:6t user_id:oInputUser title:s short_name:s thumb:2oInputDocument stickers:voInputStickerSetItem software:3s
903bcf59 aicompose.updateTone qoAiComposeTone flags:# tone:oInputAiComposeTone display_author:0B emoji_id:1l title:2s prompt:3s
9077c9ac wallet.exportSecretPhrase qowallet.SecretPhraseParts flags:# password:0oInputCheckPasswordSRP
90c894b5 users.setSecureValueErrors qB id:oInputUser errors:voSecureValueError
91006707 channels.createChannel qoUpdates flags:# broadcast:0t megagroup:1t for_import:3t forum:5t title:s about:s geo_point:2oInputGeoPoint address:2s ttl_period:4i
9156982a upload.getFileHashes qvoFileHash location:oInputFileLocation offset:l
915860ae account.getDefaultGroupPhotoEmojis qoEmojiList hash:l
91cd32a8 photos.getUserPhotos qophotos.Photos user_id:oInputUser offset:i max_id:l limit:i
91dc3f31 upload.getCdnFileHashes qvoFileHash file_token:b offset:l
925ec9ea bots.setBotGroupDefaultAdminRights qB admin_rights:oChatAdminRights
92b4494c messages.searchEmojiStickerSets qomessages.FoundStickerSets flags:# exclude_featured:0t q:s hash:l
92ceddd4 messages.createChat qomessages.InvitedUsers flags:# users:voInputUser title:s ttl_period:0i
92f6e797 ephemeral.deleteMessage qB flags:# peer:0oInputPeer receiver_id:oInputUser id:i
9308ce1b account.resetPassword qoaccount.ResetPasswordResult
9342ca07 messages.getBotCallbackAnswer qomessages.BotCallbackAnswer flags:# game:1t peer:oInputPeer msg_id:i data:0b password:2oInputCheckPasswordSRP
93773344 communities.getPeerLinkRequests qocommunities.PeerLinkRequests community:oInputChannel offset:s limit:i
]],
[37] = [[

94a495c3 messages.getQuickReplyMessages qomessages.Messages flags:# shortcut_id:i id:0vi hash:l
94c65c76 contacts.setBlocked qB flags:# my_stories_from:0t id:voInputPeer limit:i
96e6cd81 channels.editBanned qoUpdates channel:oInputChannel participant:oInputPeer banned_rights:oChatBannedRights
9709b1c2 bots.reorderUsernames qB bot:oInputUser order:vs
973478b6 contacts.getTopPeers qocontacts.TopPeers flags:# correspondents:0t bots_pm:1t bots_inline:2t phone_calls:3t forward_users:4t forward_chats:5t groups:10t channels:15t bots_app:16t bots_guestchat:17t offset:i limit:i hash:l
9738bb15 channels.toggleViewForumAsMessages qoUpdates channel:oInputChannel enabled:B
974392f2 phone.toggleGroupCallSettings qoUpdates flags:# reset_invite_hash:1t call:oInputGroupCall join_muted:0B messages_enabled:2B send_paid_messages_stars:3l
]],
[38] = [[

981b91dd payments.getStarGiftCollections qopayments.StarGiftCollections peer:oInputPeer hash:l
9857ad07 auth.finishPasskeyLogin qoauth.Authorization flags:# credential:oInputPasskeyCredential from_dc_id:0i from_auth_key_id:0l
9898ad73 smsjobs.leave qB
98e037bb account.sendVerifyEmailCode qoaccount.SentEmailCode purpose:oEmailVerifyPurpose email:s
9967ad0f communities.toggleParticipantBanned qB flags:# unban:0t community:oInputChannel participant:oInputPeer
998ab009 messages.getSavedHistory qomessages.Messages flags:# parent_peer:0oInputPeer peer:oInputPeer offset_id:i offset_date:i add_offset:i limit:i max_id:i min_id:i hash:l
9a75a1ef stories.togglePinned qvi peer:oInputPeer id:vi pinned:B
9a868f80 contacts.getBlocked qocontacts.Blocked flags:# my_stories_from:0t offset:i limit:i
9a98ad68 channels.editAdmin qoUpdates flags:# channel:oInputChannel user_id:oInputUser admin_rights:oChatAdminRights rank:0s
9adf82fe account.updateWebBrowserSettings qoaccount.WebBrowserSettings flags:# open_external_browser:0t display_close_button:1t
9ae91519 channels.restrictSponsoredMessages qoUpdates channel:oInputChannel restricted:B
9b2754a8 upload.reuploadCdnFile qvoFileHash file_token:b request_token:b
9b5ae7f9 stories.getAllReadPeerStories qoUpdates
9baa9647 channels.deleteHistory qoUpdates flags:# for_everyone:0t channel:oInputChannel max_id:i
9be28f71 feed.getFeed qofeed.FeedMessages flags:# offset_to_max_read:3t filter_id:i settings:4oFeedSourcesSettings offset_position:0oFeedPosition add_offset:i limit:i max_position:1oFeedPosition min_position:2oFeedPosition hash:l
]],
[39] = [[

9c60eb28 bots.getBotMenuButton qoBotMenuButton user_id:oInputUser
9c7f2f10 messages.getSearchResultsPositions qomessages.SearchResultsPositions flags:# peer:oInputPeer saved_peer_id:2oInputPeer filter:oMessagesFilter offset_id:i limit:i
9c9abcb1 payments.getStarGiftUpgradePreview qopayments.StarGiftUpgradePreview gift_id:l
9cd4eaf9 account.getPasswordSettings qoaccount.PasswordSettings password:oInputCheckPasswordSRP
9cdf08cd help.getSupport qohelp.Support
9da9403b messages.getRecentStickers qomessages.RecentStickers flags:# attached:0t hash:l
9dfeefb4 messages.clearRecentReactions qB
9e6b131a account.updateBusinessLocation qB flags:# geo_point:1oInputGeoPoint address:0s
9eb51445 messages.setDefaultHistoryTTL qB period:i
9ec44f93 messages.readReactions qomessages.AffectedHistory flags:# peer:oInputPeer top_msg_id:0i saved_peer_id:1oInputPeer
9f07c728 account.getContactSignUpNotification qB
9f2958dc feed.setInterestCategories qB category_ids:vi
9fab0d1a auth.resetAuthorizations qB
]],
[40] = [[

a00f32b0 messages.editChatParticipantRank qoUpdates peer:oInputPeer participant:oInputPeer rank:s
a0ab6cc6 channels.getParticipant qochannels.ChannelParticipant channel:oInputChannel participant:oInputPeer
a0b80cf8 messages.deleteParticipantReactions qB peer:oInputPeer participant:oInputPeer
a1405817 messages.sendScreenshotNotification qoUpdates peer:oInputPeer reply_to:oInputReplyTo random_id:l
a1974d72 payments.getUniqueStarGift qopayments.UniqueStarGift slug:s
a1b70815 bots.getBotRecommendations qousers.Users bot:oInputUser
a2185cab messages.deleteChatUser qoUpdates flags:# revoke_history:0t chat_id:l user_id:oInputUser
a2197cf6 payments.createOnrampSession qoOnrampSession flags:# provider:s crypto_currency:s address:s payment_method:0s base_currency:1s base_amount:2s memo:3s theme:4s success_return_url:5s fail_return_url:6s crypto_amount:7s
a24f493a payments.cancelStarGiftOnchainSale qopayments.StarGiftOnchainSalePayload slug:s
a26a7fa5 account.updateBusinessAwayMessage qB flags:# message:0oInputBusinessAwayMessage
a2875319 messages.migrateChat qoUpdates chat_id:l
a2952b54 channels.toggleForum qoUpdates channel:oInputChannel enabled:B tabs:B sidebar:B
a29cd42c messages.getSuggestedDialogFilters qvoDialogFilterSuggested
a2a5594d bots.getPreviewMedias qvoBotPreviewMedia bot:oInputUser
a2b5a3f6 messages.getExportedChatInvites qomessages.ExportedChatInvites flags:# revoked:3t peer:oInputPeer admin_id:oInputUser offset_date:2i offset_link:2s limit:i
a2c0cf74 account.deleteAccount qB flags:# reason:s password:0oInputCheckPasswordSRP
a319e569 payments.getSavedStarGifts qopayments.SavedStarGifts flags:# exclude_unsaved:0t exclude_saved:1t exclude_unlimited:2t exclude_unique:4t sort_by_value:5t exclude_upgradable:7t exclude_unupgradable:8t peer_color_available:9t exclude_hosted:10t peer:oInputPeer collection_id:6i offset:s limit:i
a36396e5 stories.createAlbum qoStoryAlbum peer:oInputPeer title:s stories:vi
]],
[41] = [[

a423bb51 messages.editInlineBotMessage qB flags:# no_webpage:1t invert_media:16t id:oInputBotInlineMessageID message:11s media:14oInputMedia reply_markup:2oReplyMarkup entities:3voMessageEntity rich_message:23oInputRichMessage
a455de90 messages.exportChatInvite qoExportedChatInvite flags:# legacy_revoke_permanent:2t request_needed:3t peer:oInputPeer expire_date:0i usage_limit:1i title:4s subscription_pricing:5oStarsSubscriptionPricing
a5273abf phone.editGroupCallParticipant qoUpdates flags:# call:oInputGroupCall participant:oInputPeer muted:0B volume:1i raise_hand:2B video_stopped:3B video_paused:4B presentation_paused:5B
a556dac8 stories.readStories qvi peer:oInputPeer max_id:i
a56a8b60 stories.getChatsToSend qomessages.Chats
a5866b41 messages.editChatDefaultBannedRights qoUpdates peer:oInputPeer banned_rights:oChatBannedRights
a59b102f account.updatePasswordSettings qB password:oInputCheckPasswordSRP new_settings:oaccount.PasswordInputSettings
a5a356f9 account.sendVerifyPhoneCode qoauth.SentCode phone_number:s settings:oCodeSettings
a5d0514d payments.getStarGiftActiveAuctions qopayments.StarGiftActiveAuctions hash:l
a5eec345 messages.translateText qomessages.TranslatedText flags:# peer:0oInputPeer id:0vi text:1voTextWithEntities to_lang:s tone:2s
a60ab9ce account.getDefaultBackgroundEmojis qoEmojiList hash:l
a614d034 account.updateBusinessIntro qB flags:# intro:0oInputBusinessIntro
a63859ec communities.create qoUpdates flags:# hidden:1t title:s about:0s peer:oInputPeer
a6437ef6 stats.getStoryPublicForwards qostats.PublicForwards peer:oInputPeer id:i offset:s limit:i
a663e830 communities.getJoinedCommunities qomessages.Chats
a6b1e39a chatlists.joinChatlistInvite qoUpdates slug:s peers:voInputPeer
a6bb795d wallet.getTransactionsByMsgHash qowallet.Transactions msg_hash:vs
a731e257 messages.toggleDialogPin qB flags:# pinned:0t peer:oInputDialogPeer
a74ece2d smsjobs.join qB
a75d90fb wallet.getStakingInfo qowallet.StakingInfo
a76a5392 stickers.setStickerSetThumb qomessages.StickerSet flags:# stickerset:oInputStickerSet thumb:0oInputDocument thumb_document_id:1l
a7ffb56e wallet.tonConnectGetSessions qowallet.TonConnectSessions
]],
[42] = [[

a850a693 channels.reportAntiSpamFalsePositive qB channel:oInputChannel msg_id:i
a85bd1c2 messages.editChatAdmin qB chat_id:l user_id:oInputUser is_admin:B
a8830a83 wallet.getTransactions qowallet.Transactions flags:# inbound:0t outbound:1t offset:s limit:i
a929597a account.getAuthorizationForm qoaccount.AuthorizationForm bot_id:l scope:s public_key:s
aa2769ed bots.sendCustomRequest qoDataJSON custom_method:s params:oDataJSON
aac7b717 auth.signUp qoauth.Authorization flags:# no_joined_notifications:0t phone_number:s phone_code_hash:s first_name:s last_name:s
ab42441a stats.getBroadcastStats qostats.BroadcastStats flags:# dark:0t channel:oInputChannel
ab83b33a wallet.getState qoWalletState
abbbd346 messages.summarizeText qoTextWithEntities flags:# peer:oInputPeer id:i to_lang:0s tone:2s
abcfa9fd help.getPeerProfileColors qohelp.PeerColors hash:i
abd59201 aicompose.getTones qoaicompose.Tones hash:l
]],
[43] = [[

ac806d61 stories.getAlbumStories qostories.Stories peer:oInputPeer album_id:i offset:i limit:i
ac81bbde messages.toggleSavedDialogPin qB flags:# pinned:0t peer:oInputDialogPeer
ac8505a5 messages.deletePollAnswer qoUpdates peer:oInputPeer msg_id:i option:b
aca9fd2e invokeWithTakeout qoX takeout_id:l query:q
ad0fa15c messages.saveDraft qB flags:# no_webpage:1t invert_media:6t reply_to:4oInputReplyTo peer:oInputPeer message:s entities:3voMessageEntity media:5oInputMedia effect:7l suggested_post:8oSuggestedPost rich_message:9oInputRichMessage
ad399cee channels.setBoostsToUnblockRestrictions qoUpdates channel:oInputChannel boosts:i
ad5648e8 payments.deleteStarGiftCollection qB peer:oInputPeer collection_id:i
adbb0f94 invokeWithReCaptcha qoX token:s query:q
adcbbcda account.getAutoSaveSettings qoaccount.AutoSaveSettings
ae59db5f stories.deleteStories qvi peer:oInputPeer id:vi
aed6e4f5 payments.upgradeStarGift qoUpdates flags:# keep_original_details:0t stargift:oInputSavedStarGift
]],
[44] = [[

b0711d83 bots.getAdminedBots qvoUser
b08f922a messages.deleteHistory qomessages.AffectedHistory flags:# just_clear:0t revoke:1t peer:oInputPeer max_id:i min_date:2i max_date:3i
b0d81a83 messages.prolongWebView qB flags:# silent:5t peer:oInputPeer bot:oInputUser query_id:l reply_to:0oInputReplyTo send_as:13oInputPeer
b0f9684f payments.craftStarGift qoUpdates stargift:voInputSavedStarGift
b106e66c messages.editMessage qoUpdates flags:# no_webpage:1t invert_media:16t peer:oInputPeer id:i message:11s media:14oInputMedia reply_markup:2oReplyMarkup entities:3voMessageEntity schedule_date:15i schedule_repeat_period:18i quick_reply_shortcut_id:17i rich_message:23oInputRichMessage
b1d11410 phone.sendGroupCallMessage qoUpdates flags:# call:oInputGroupCall random_id:l message:oTextWithEntities allow_paid_stars:0l send_as:1oInputPeer
b1f2061f messages.getDocumentByHash qoDocument sha256:b size:l mime_type:s
b2028afb stories.incrementStoryViews qB peer:oInputPeer id:vi
b2081a35 messages.toggleNoForwards qoUpdates flags:# peer:oInputPeer enabled:B request_msg_id:0i
b26732a9 account.saveMusic qB flags:# unsave:0t id:oInputDocument after_id:1oInputDocument
b288bc7d account.getAllSecureValues qvoSecureValue
b2cbc1c0 phone.discardCall qoUpdates flags:# video:0t peer:oInputPhoneCall duration:i reason:oPhoneCallDiscardReason connection_id:l
b2e8ba03 aicompose.getTone qoaicompose.Tones tone:oInputAiComposeTone
b304a621 upload.saveFilePart qB file_id:l file_part:i bytes:b
]],
[45] = [[

b4352016 stories.getStoriesArchive qostories.Stories peer:oInputPeer offset_id:i limit:i
b436c1ff feed.readFeed qoUpdates filter_id:i max_position:oFeedPosition
b43df344 messages.startHistoryImport qB peer:oInputPeer import_id:l
b455a106 payments.getSavedStarGift qopayments.SavedStarGifts stargift:voInputSavedStarGift
b45ced1d channels.reorderUsernames qB channel:oInputChannel order:vs
b5052fea messages.toggleStickerSets qB flags:# uninstall:0t archive:1t unarchive:2t stickersets:voInputStickerSet
b550d328 contacts.unblock qB flags:# my_stories_from:0t id:oInputPeer
b574b16b account.setContentSettings qB flags:# sensitive_enabled:0t
b57d903e payments.sendStarGiftOnchainOffer qopayments.StarGiftOnchainOfferTx slug:s amount:l duration:i random_id:l
b59cf977 phone.checkGroupCall qvi call:oInputGroupCall sources:vi
b627f3aa bots.reorderPreviewMedias qB bot:oInputUser lang_code:s order:voInputMedia
b6c8c393 contacts.getSponsoredPeers qocontacts.SponsoredPeers q:s
b6c8f12b payments.validateRequestedInfo qopayments.ValidatedRequestedInfo flags:# save:0t invoice:oInputInvoice info:oPaymentRequestedInfo
b6e0a3f5 stats.getMessageStats qostats.MessageStats flags:# dark:0t channel:oInputChannel msg_id:i
b7d998f0 payments.getConnectedStarRefBot qopayments.ConnectedStarRefBots peer:oInputPeer bot:oInputUser
]],
[46] = [[

b80e5fe4 messages.setHistoryTTL qoUpdates peer:oInputPeer period:i
b81b93d4 help.getPremiumPromo qohelp.PremiumPromo
b86e380e messages.getPollVotes qomessages.VotesList flags:# peer:oInputPeer id:i option:0b offset:1s limit:i
b880bc4b account.deleteSecureValue qB types:voSecureValueType
b8a0a1a8 messages.getAllStickers qomessages.AllStickers hash:l
b8f106e3 messages.setBotGuestChatResult qoInputBotInlineMessageID query_id:l result:oInputBotInlineResult
b9b2881f stories.getStoryReactionsList qostories.StoryReactionsList flags:# forwards_first:2t peer:oInputPeer id:i reaction:0oReaction offset:1s limit:i
b9cdc5ee messages.getFactCheck qvoFactCheck peer:oInputPeer msg_id:vi
b9d9a38d account.toggleSponsoredMessages qB enabled:B
b9ffc55b messages.faveSticker qB id:oInputDocument unfave:B
ba4a3b5b messages.readSavedHistory qB parent_peer:oInputPeer peer:oInputPeer max_id:i
ba6705f0 contacts.editCloseFriends qB id:vl
ba6cd9aa messages.getTranscriptionLangs qvs flags:# peer:0oInputPeer
ba7a1dba feed.getInterestCategories qofeed.InterestCategories hash:l
ba8d5f35 ephemeral.sendMessage qoUpdates flags:# invert_media:6t welcome:7t anchor:9t noforwards:10t peer:8oInputPeer receiver_id:oInputUser query_id:0l message:s entities:1voMessageEntity media:2oInputMedia reply_markup:3oReplyMarkup rich_message:4oInputRichMessage random_id:l reply_to:5oInputReplyTo
ba9ee679 messages.requestChatJoinWebView qoWebViewResult flags:# query_id:l theme_params:0oDataJSON platform:s
bb12a419 messages.setInlineBotResults qB flags:# gallery:0t private:1t query_id:l results:voInputBotInlineResult cache_time:i next_offset:2s switch_pm:3oInlineBotSwitchPM switch_webview:4oInlineBotWebView
bb3b9804 account.resetWallPapers qB
bb8125ba messages.getTopReactions qomessages.Reactions limit:i hash:l
]],
[47] = [[

bcf22685 phone.inviteConferenceCallParticipant qoUpdates flags:# video:0t call:oInputGroupCall user_id:oInputUser
bd0415c4 stories.togglePeerStoriesHidden qB peer:oInputPeer hidden:B
bd0d99eb bots.exportBotToken qobots.ExportedBotToken bot:oInputUser revoke:B
bd1efd3e payments.getStarsGiveawayOptions qvoStarsGiveawayOption
bd38850a messages.sendScheduledMessages qoUpdates peer:oInputPeer id:vi
bd7f90ac messages.getUnreadReactions qomessages.Messages flags:# peer:oInputPeer top_msg_id:0i saved_peer_id:1oInputPeer offset_id:i add_offset:i limit:i max_id:i min_id:i
bdbb0464 messages.getScheduledMessages qomessages.Messages peer:oInputPeer id:vi
bdca2f75 messages.editExportedChatInvite qomessages.ExportedChatInvite flags:# revoked:2t peer:oInputPeer link:s expire_date:0i usage_limit:1i request_needed:3B title:4s
bdf93428 messages.getDefaultTagReactions qomessages.Reactions hash:l
be1e85ba fragment.getCollectibleInfo qofragment.CollectibleInfo collectible:oInputCollectible
bf25b7f3 bots.getRequestedWebViewButton qoKeyboardButton bot:oInputUser webapp_req_id:s
bf899aa0 account.setAuthorizationTTL qB authorization_ttl_days:i
bfe3dd3d communities.toggleAllPeerLinkRequestApproval qB flags:# reject:0t community:oInputChannel
]],
[48] = [[

c00ec7d3 payments.getStarsTopupOptions qvoStarsTopupOption
c0111fe3 channels.deleteChannel qoUpdates channel:oInputChannel
c0977421 help.getPromoData qohelp.PromoData
c0a2ea9f payments.depositStarGift qopayments.StarGiftDepositPayload flags:# hide_sender:0t peer:oInputPeer slug:s
c0c4edc9 payments.checkCanSendGift qopayments.CheckCanSendGiftResult gift_id:l
c0cf7646 messages.sendInlineBotResult qoUpdates flags:# silent:5t background:6t clear_draft:7t hide_via:11t peer:oInputPeer reply_to:0oInputReplyTo random_id:l query_id:l id:s schedule_date:10i send_as:13oInputPeer quick_reply_shortcut:17oInputQuickReplyShortcut allow_paid_stars:21l
c1cbd5b6 account.cancelPasswordEmail qB
c240e3cf payments.updateStarGiftOnchainPrice qopayments.StarGiftOnchainSalePayload slug:s amount:l
c2510192 bots.getPopularAppBots qobots.PopularAppBots offset:s limit:i
c27dfa68 stats.getPollStats qostats.PollStats flags:# dark:0t peer:oInputPeer msg_id:i
c2c00779 wallet.tonConnectSubmitConnectResult qB flags:# error:0t session_id:l challenge_answer:b body:b trace_id:1s
c32af4cc payments.reorderStarGiftCollections qB peer:oInputPeer order:vi
]],
[49] = [[

c4563590 payments.getStarGifts qopayments.StarGifts hash:i
c4a353ee contacts.getStatuses qvoContactStatus
c558d8ab phone.getGroupParticipants qophone.GroupParticipants call:oInputGroupCall ids:voInputPeer sources:vi offset:s limit:i
c563c1e4 messages.updateDialogFiltersOrder qB order:vi
c5ba3d86 account.reportPeer qB peer:oInputPeer reason:oReportReason message:s
c661ad08 help.getPassportConfig qohelp.PassportConfig hash:i
c6701900 phone.sendConferenceCallBroadcast qoUpdates call:oInputGroupCall block:b
c704147d bots.removeUsername qB bot:oInputUser username:s
c727bb3b account.installTheme qB flags:# dark:0t theme:1oInputTheme format:2s base_theme:3oBaseTheme
c7770878 payments.changeStarsSubscription qB flags:# peer:oInputPeer subscription_id:s canceled:0B
c78fe460 messages.installStickerSet qomessages.StickerSetInstallResult stickerset:oInputStickerSet archived:B
]],
[50] = [[

c840bdc7 feed.getSettings qoFeedSettings
c8a0ec74 messages.getStickerSet qomessages.StickerSet stickerset:oInputStickerSet hash:i
c8ca817b payments.getStarGiftWithdrawalUrl qopayments.StarGiftWithdrawalUrl flags:# stargift:oInputSavedStarGift tmp_password:b
c9a47b0b messages.checkUrlAuthMatchCode qB url:s match_code:s
c9e01e7b messages.requestMainWebView qoWebViewResult flags:# compact:7t fullscreen:8t peer:oInputPeer bot:oInputUser start_param:1s theme_params:0oDataJSON platform:s
c9e33d54 channels.inviteToChannel qomessages.InvitedUsers channel:oInputChannel users:voInputUser
c9f81ce8 account.setPrivacy qoaccount.PrivacyRules key:oInputPrivacyKey rules:voInputPrivacyRule
ca8ae8ba account.invalidateSignInCodes qB codes:vs
cb9deff6 auth.reportMissingCode qB phone_number:s phone_code_hash:s mnc:s
cb9f372d invokeAfterMsg qoX msg_id:l query:q
cbc097bb messages.reportNotSpam qB peer:oInputPeer
cbc6d107 messages.addChatUser qomessages.InvitedUsers chat_id:l user_id:oInputUser fwd_limit:i
cbea6bc4 phone.joinGroupCallPresentation qoUpdates call:oInputGroupCall params:oDataJSON
]],
[51] = [[

cc5b67cc messages.getAttachedStickers qvoStickerSetCovered media:oInputStickeredMedia
cc5bebb3 payments.fulfillStarsSubscription qB peer:oInputPeer subscription_id:s
cc6e0c11 account.updateBirthday qB flags:# birthday:0oBirthday
cc931046 wallet.tonConnectCreateSession qoTonConnectSession dapp_client_id:s manifest_url:s
ccfddf96 messages.saveDefaultSendAs qB peer:oInputPeer send_as:oInputPeer
cd984aa5 langpack.getDifference qoLangPackDifference lang_pack:s lang_code:s from_version:i
cdaf63c7 toncenter.getStreamingUrl qotoncenter.StreamingUrl
cdd42a05 auth.bindTempAuthKey qB perm_auth_key_id:l nonce:l expires_at:i encrypted_message:b
ce03da83 chatlists.getExportedInvites qochatlists.ExportedInvites chatlist:oInputChatlist
cecc1134 messages.editForumTopic qoUpdates flags:# peer:oInputPeer topic_id:i title:0s icon_emoji_id:1l closed:2B hidden:3B
cf1592db messages.reportSpam qB peer:oInputPeer
cf9c725b ephemeral.editMessage qoUpdates flags:# invert_media:5t welcome:6t peer:7oInputPeer receiver_id:oInputUser id:i message:0s media:3oInputMedia entities:1voMessageEntity reply_markup:2oReplyMarkup rich_message:4oInputRichMessage
cff43f61 account.setContactSignUpNotification qB silent:B
]],
[52] = [[

d069ccde stories.startLive qoUpdates flags:# pinned:2t noforwards:4t rtmp_stream:5t peer:oInputPeer caption:0s entities:1voMessageEntity privacy_rules:voInputPrivacyRule random_id:l messages_enabled:6B send_paid_messages_stars:7l
d09bf9b7 feed.setExpandedView qoFeedSettings expanded_view:B
d0b5e1fc messages.getMyStickers qomessages.MyStickers offset_id:l limit:i
d179d494 wallet.getBackupHolderDcs qvowallet.HolderDc
d1810907 stories.searchPosts qostories.FoundStories flags:# hashtag:0s area:1oMediaArea peer:2oInputPeer offset:s limit:i
d1b4ab14 aicompose.getToneExample qoAiComposeToneExample tone:oInputAiComposeTone num:i
d1d7efc5 payments.getStarsRevenueAdsAccountUrl qopayments.StarsRevenueAdsAccountUrl peer:oInputPeer
d1da940c messages.deleteFactCheck qoUpdates peer:oInputPeer msg_id:i
d2816f10 messages.deleteTopicHistory qomessages.AffectedHistory peer:oInputPeer top_msg_id:i
d2aaf7ec messages.updatePinnedMessage qoUpdates flags:# silent:0t unpin:1t pm_oneside:2t peer:oInputPeer id:i
d348bc44 contacts.getLocated qoUpdates flags:# background:1t geo_point:oInputGeoPoint self_expires:0i
d35983e8 payments.getCurrencyRates qopayments.CurrencyRates
d360e72c help.getSupportName qohelp.SupportName
d3c96bc8 payments.getStarsGiftOptions qvoStarsGiftOption flags:# user_id:0oInputUser
d3e03124 messages.toggleTodoCompleted qoUpdates peer:oInputPeer msg_id:i completed:vi incompleted:vi
]],
[53] = [[

d464a42b messages.deleteExportedChatInvite qB peer:oInputPeer link:s
d483f2a8 messages.getQuickReplies qomessages.QuickReplies hash:l
d58f130a messages.setBotCallbackAnswer qB flags:# alert:1t query_id:l message:0s url:2s cache_time:i
d5a5d3a1 messages.getStickers qomessages.Stickers emoticon:s hash:l
d5b10c26 messages.getEmojiURL qoEmojiURL lang_code:s
d638de89 account.getChatThemes qoaccount.Themes hash:l
d63d94e0 messages.getPinnedSavedDialogs qomessages.SavedDialogs
d63f61ce wallet.tonConnectCloseSession qB flags:# session_id:l body:0b
d6753386 account.getDefaultEmojiStatuses qoaccount.EmojiStatuses hash:l
d69b8361 account.saveAutoSaveSettings qB flags:# users:0t chats:1t broadcasts:2t peer:3oInputPeer settings:oAutoSaveSettings
d6b94df2 messages.getPinnedDialogs qomessages.PeerDialogs folder_id:i
d704f985 channels.editChannelNews qoUpdates channel:oInputChannel news:B
d766e3ea communities.toggleCommunityCollapsedInDialogs qoUpdates flags:# collapsed:0t community:oInputChannel
]],
[54] = [[

d83d70c1 payments.clearSavedInfo qB flags:# credentials:0t info:1t
d897bc66 auth.requestPasswordRecovery qoauth.PasswordRecovery
d89a83a3 users.getRequirementsToContact qvoRequirementToContact id:voInputUser
d8aa3671 channels.updateColor qoUpdates flags:# for_profile:1t channel:oInputChannel color:2i background_emoji_id:0l
d8c72eec wallet.replaceWallet qoWalletState flags:# wallet:oInputWalletReplacement password:0oInputCheckPasswordSRP
d91ffad6 payments.getStarsRevenueStats qopayments.StarsRevenueStats flags:# dark:0t ton:1t peer:oInputPeer
d94305e0 account.updatePersonalChannel qB channel:oInputChannel
d9ba2e54 contacts.addContact qoUpdates flags:# add_phone_privacy_exception:0t id:oInputUser first_name:s last_name:s phone:s note:1oTextWithEntities
d9e5d9e2 wallet.sendTransfer qoUpdates flags:# data_normal:b data_gasless:0b user_id:oInputUser random_id:l
da80f42f help.getPeerColors qohelp.PeerColors hash:i
dadbc950 account.getPrivacy qoaccount.PrivacyRules key:oInputPrivacyKey
daecc589 messages.composeMessageWithAI qomessages.ComposedMessageWithAI flags:# proofread:0t emojify:3t text:oTextWithEntities translate_to_lang:1s tone:2oInputAiComposeTone
daeda864 contacts.getBirthdays qocontacts.ContactBirthdays
db7e1747 account.resetNotifySettings qB
db9ac18d ephemeral.getWelcomeMessages qoephemeral.WelcomeMessages peer:oInputPeer hash:l
]],
[55] = [[

dc0242c8 messages.sendWebViewData qoUpdates bot:oInputUser random_id:l button_text:s data:s
dcd914fd bots.getBotInfo qobots.BotInfo flags:# bot:0oInputUser lang_code:s
dcdf8607 stats.getMegagroupStats qostats.MegagroupStats flags:# dark:0t channel:oInputChannel
dd289f8e invokeWithBusinessConnection qoX connection_id:s query:q
dd39316a aicompose.deleteTone qB tone:oInputAiComposeTone
ddbcd819 messages.reportMusicListen qB id:oInputDocument listened_duration:i
de270467 feed.setForYouSettings qoFeedSettings flags:# translate_to_lang:0s do_not_translate_langs:1vs
de7b673d upload.saveBigFilePart qB file_id:l file_part:i file_total_parts:i bytes:b
de91436e messages.importChatInvite qomessages.ChatInviteJoinResult hash:s
dea20a39 messages.getAvailableEffects qomessages.AvailableEffects hash:i
def60797 messages.editChatAbout qB peer:oInputPeer about:s
df04dd4e messages.getChatInviteImporters qomessages.ChatInviteImporters flags:# requested:0t subscription_expired:3t peer:oInputPeer link:1s q:2s offset_date:i offset_user:oInputUser limit:i
df77f3bc account.resetAuthorization qB hash:l
dffd50d3 payments.assignPlayMarketTransaction qoUpdates receipt:oDataJSON purpose:oInputStorePaymentPurpose
]],
[56] = [[

e06645fa payments.getOnrampQuote qoOnrampQuote flags:# provider:s crypto_currency:s base_currency:s base_amount:0s crypto_amount:1s payment_method:2s
e085f4ea messages.hideAllChatJoinRequests qoUpdates flags:# approved:0t peer:oInputPeer link:1s
e089f8f5 chatlists.joinChatlistUpdates qoUpdates chatlist:oInputChatlist peers:voInputPeer
e09d5faf account.getSavedMusicIds qoaccount.SavedMusicIds hash:l
e105e910 messages.deleteQuickReplyMessages qoUpdates shortcut_id:i id:vi
e14c4a71 photos.uploadContactProfilePhoto qophotos.Photo flags:# suggest:3t save:4t user_id:oInputUser file:0oInputFile video:1oInputFile video_start_ts:2d video_emoji_markup:5oVideoSize
e1902288 account.getSavedRingtones qoaccount.SavedRingtones hash:l
e2750328 account.getDefaultProfilePhotoEmojis qoEmojiList hash:l
e320c158 account.getAuthorizations qoaccount.Authorizations
e34c0dd6 bots.getBotCommands qvoBotCommand scope:oBotCommandScope lang_code:s
e39a8f03 account.uploadWallPaper qoWallPaper flags:# for_chat:0t file:oInputFile mime_type:s settings:oWallPaperSettings
e3ac4c61 bots.checkUsername qB flags:# additional:0t username:s
e3b7f82c messages.deleteParticipantReaction qoUpdates peer:oInputPeer msg_id:i participant:oInputPeer
]],
[57] = [[

e40ca104 messages.getCommonChats qomessages.Chats user_id:oInputUser max_id:l limit:i
e42ce9c9 account.getUniqueGiftChatThemes qoaccount.ChatThemes offset:s limit:i hash:l
e47cb579 messages.togglePeerTranslations qB flags:# disabled:0t peer:oInputPeer
e4a2d5d0 messages.reportFeedEvents qB events:voInputFeedEvent
e4c9dede account.requestSimBindOutbound qoaccount.SimBindChallenge
e4cb9580 channels.toggleJoinToSend qoUpdates channel:oInputChannel enabled:B
e4fca4a3 payments.editConnectedStarRefBot qopayments.ConnectedStarRefBots flags:# revoked:0t peer:oInputPeer link:s
e58e95d2 messages.deleteMessages qomessages.AffectedMessages flags:# revoke:0t id:vi
e5afa56d phone.sendGroupCallEncryptedMessage qB call:oInputGroupCall encrypted_message:b
e5b17f2b bots.createBot qoUser flags:# via_deeplink:0t name:s username:s manager_id:oInputUser
e5f672fa messages.setBotShippingResults qB flags:# query_id:l error:0s shipping_options:1voShippingOption
e6213f4d bots.answerWebhookJSONQuery qB query_id:l data:oDataJSON
e6aa647f phone.exportGroupCallInvite qophone.ExportedGroupCallInvite flags:# can_self_unmute:0t call:oInputGroupCall
e6d7795e feed.translatePosts qomessages.TranslatedText posts:voInputFeedPost to_lang:s
e6df7378 messages.startBot qoUpdates bot:oInputUser peer:oInputPeer random_id:l start_param:s
e71a4810 bots.setJoinChatResults qB query_id:l result:oJoinChatBotResult
e785a43f channels.getSendAs qochannels.SendAsPeers flags:# for_paid_reactions:0t for_live_stories:1t peer:oInputPeer
]],
[58] = [[

e822649d messages.getGameHighScores qomessages.HighScores peer:oInputPeer id:i user_id:oInputUser
e882a9e1 ephemeral.deleteWelcomeMessage qB peer:oInputPeer id:i
e894ad4d auth.acceptLoginToken qoAuthorization token:b
e9ce781c payments.resolveStarGiftOffer qoUpdates flags:# decline:0t offer_msg_id:i
ea1f0c52 account.getPasskeys qoaccount.Passkeys
ea8ca4f9 channels.setStickers qB channel:oInputChannel stickerset:oInputStickerSet
eab5dc38 channels.readMessageContents qB channel:oInputChannel id:vi
eabbb94c channels.togglePreHistoryHidden qoUpdates channel:oInputChannel enabled:B
eac343c0 messages.editWidgetData qB flags:# widget_id:l public_data:s cache_time:0i
eb2b4cf6 account.getGlobalPrivacySettings qoGlobalPrivacySettings
]],
[59] = [[

ec2030ae payments.withdrawStarGift qB flags:# keep_on_profile:0t stargift:oInputSavedStarGift tmp_password:b
ec22cfcd help.setBotUpdatesStatus qB pending_updates_count:i message:s
ec86017a account.registerDevice qB flags:# no_muted:0t token_type:i token:s app_sandbox:B secret:b other_uids:vl
ece2a0e6 channels.getMessageAuthor qoUser channel:oInputChannel id:i
ed7bf82b feed.getHiddenChannels qofeed.HiddenChannels flags:# query:0s offset:s limit:i
ed9f30c5 bots.updateUserEmojiStatus qB user_id:oInputUser emoji_status:oEmojiStatus
eda3e33b messages.getPollResults qoUpdates peer:oInputPeer msg_id:i poll_hash:l
edbe6ccb payments.updateStarGiftPrice qoUpdates stargift:oInputSavedStarGift resell_amount:oStarsAmount
edd49ef0 channels.toggleSlowMode qoUpdates channel:oInputChannel seconds:i
ee72f79a help.acceptTermsOfService qB id:oDataJSON
ee9f88a6 phone.getGroupCallChainBlocks qoUpdates call:oInputGroupCall sub_chain_id:i offset:i limit:i
eeb0d625 stories.getAllStories qostories.AllStories flags:# next:1t hidden:2t state:0s
ef500eab account.reorderUsernames qB order:vs
ef7c213a phone.getGroupCallJoinAs qophone.JoinAsPeers peer:oInputPeer
efd48c89 messages.getDialogFilters qomessages.DialogFilters
efd9a6a2 messages.getPeerSettings qomessages.PeerSettings peer:oInputPeer
efea3803 langpack.getStrings qvoLangPackString lang_pack:s lang_code:s keys:vs
]],
[60] = [[

f0d3e6a8 channels.updateEmojiStatus qoUpdates channel:oInputChannel emoji_status:oEmojiStatus
f107e790 messages.getUnreadMentions qomessages.Messages flags:# peer:oInputPeer top_msg_id:0i offset_id:i add_offset:i limit:i max_id:i min_id:i
f128c708 phone.toggleGroupCallRecord qoUpdates flags:# start:0t video:2t call:oInputGroupCall title:1s video_portrait:2B
f12e57c9 channels.editPhoto qoUpdates channel:oInputChannel photo:oInputChatPhoto
f132e3ef bots.allowSendMessage qoUpdates bot:oInputUser
f1d0fbd3 messages.checkQuickReplyShortcut qB shortcut:s
f21f7f2f messages.savePreparedInlineMessage qomessages.BotPreparedInlineMessage flags:# result:oInputBotInlineResult user_id:oInputUser peer_types:0voInlineQueryPeerType
f257106c account.saveTheme qB theme:oInputTheme unsave:B
f2c4f24d channels.searchPosts qomessages.Messages flags:# hashtag:0s query:1s offset_rate:i offset_peer:oInputPeer offset_id:i limit:i allow_paid_stars:2l
f2f2330a langpack.getLangPack qoLangPackDifference lang_pack:s lang_code:s
f393aea0 messages.discardEncryption qB flags:# delete_history:0t chat_id:i
f3ed4c73 account.acceptAuthorization qB bot_id:l scope:s public_key:s value_hashes:voSecureValueHash credentials:oSecureCredentialsEncrypted
]],
[61] = [[

f4239425 payments.getGiveawayInfo qopayments.GiveawayInfo peer:oInputPeer msg_id:i
f44a8315 channels.reportSpam qB channel:oInputChannel participant:oInputPeer id:vi
f4599ef2 messages.getShareThemeBackdrops qoShareThemeBackdrops hash:i
f46f432c wallet.unstake qowallet.StakingPrepared flags:# withdraw_all:0t amount:l
f4946757 bots.setCustomVerification qB flags:# enabled:1t bot:0oInputUser peer:oInputPeer custom_description:2oTextWithEntities
f50dbaa1 help.dismissSuggestion qB peer:oInputPeer suggestion:s
f516760b messages.getScheduledHistory qomessages.Messages peer:oInputPeer hash:l
f53925cf wallet.fetchEncryptedSecretPhrasePart qowallet.EncryptedSecretPhrasePart token:s public_key:b
f5537ebc stickers.changeSticker qomessages.StickerSet flags:# sticker:oInputDocument emoji:0s mask_coords:1oMaskCoords keywords:2s
f5b5563f account.deletePasskey qB id:s
f5dad378 channels.getGroupsForDiscussion qomessages.Chats
f5e5a683 account.confirmSimBindOutbound qoUpdates token:s
f624bc1e messages.editMessageWidgetData qoUpdates flags:# peer:oInputPeer id:i public_data:0s chat_data:1s
f64daf43 messages.requestEncryption qoEncryptedChat user_id:oInputUser random_id:i g_a:b
f64f54f7 phone.deleteGroupCallMessages qoUpdates flags:# report_spam:0t call:oInputGroupCall messages:vi
f6e26854 payments.applyGiftCode qoUpdates slug:s
f743b857 messages.editChatCreator qoUpdates peer:oInputPeer user_id:oInputUser password:oInputCheckPasswordSRP
f7760f51 stickers.removeStickerFromSet qomessages.StickerSet sticker:oInputDocument
]],
[62] = [[

f831a20f contacts.acceptContact qoUpdates id:oInputUser
f836aa95 channels.leaveChannel qoUpdates channel:oInputChannel
f8654027 contacts.exportContactToken qoExportedContactToken
f87eabab communities.getParticipantJoinedChats qocommunities.ParticipantJoinedChats community:oInputChannel participant:oInputPeer
f8b036af channels.getAdminedPublicChannels qomessages.Chats flags:# by_location:0t check_limit:1t for_personal:2t for_community_peer:3t
f8cdec6a messages.setBotWidgetQueryAnswer qB flags:# query_id:l result:0s
f96e55de messages.uninstallStickerSet qB stickerset:oInputStickerSet
f9cbe409 messages.deletePhoneCallHistory qomessages.AffectedFoundMessages flags:# revoke:0t
fa8cc6f5 account.reportProfilePhoto qB peer:oInputPeer photo_id:oInputPhoto reason:oReportReason message:s
fac67d3c wallet.tonConnectSubmitResponse qB flags:# session_id:l msg_id:i body:b trace_id:0s
fb7e8ca7 messages.getEmojiGameInfo qomessages.EmojiGameInfo
fbba9ede payments.acceptStarGiftOnchainOffer qopayments.StarGiftOnchainOfferTx offer_msg_id:i
fbd3de6b account.updateEmojiStatus qB emoji_status:oEmojiStatus
fbfca18f messages.getEmojiStickers qomessages.AllStickers hash:l
]],
[63] = [[

fc22dbd8 feed.setSelectedTab qoFeedSettings open_added:B
fc533372 users.suggestBirthday qoUpdates id:oInputUser birthday:oBirthday
fc78af9b messages.report qoReportResult peer:oInputPeer id:vi option:b message:s
fc8ddbea account.getWallPaper qoWallPaper wallpaper:oInputWallPaper
fcc22359 bots.editProfileWidgetChatData qB user_id:oInputUser chat_data:s
fd05dd00 payments.getCraftStarGifts qopayments.SavedStarGifts gift_id:l offset:s limit:i
fd2dda49 messages.toggleDialogFilterTags qB enabled:B
fda68d36 messages.getMessageEditData qomessages.MessageEditData peer:oInputPeer id:i
fdbcd714 chatlists.getLeaveChatlistSuggestions qvoPeer chatlist:oInputChatlist
fe2eda76 account.toggleNoPaidMessagesException qB flags:# refund_charged:0t require_payment:2t parent_peer:1oInputPeer user_id:oInputUser
feed5769 account.installWallPaper qB wallpaper:oInputWallPaper settings:oWallPaperSettings
ff7a9383 phone.sendSignalingData qB peer:oInputPhoneCall data:b
ffb6d4ca stickers.changeStickerPosition qomessages.StickerSet sticker:oInputDocument position:i
]],
}
