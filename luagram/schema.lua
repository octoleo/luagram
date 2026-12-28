-- Generated from Telegram API declarations by tools/schema.sh. See docs/schema.md.
return {layer = 237,
[0] = [[

004a8537 securePasswordKdfAlgoUnknown oSecurePasswordKdfAlgo
004b572c inputRichMessageMarkdown oInputRichMessage flags:# rtl:0t noautolink:1t markdown:s files:2voInputRichFile
007efe0e storage.fileJpeg ostorage.FileType
0084cd5a updateTranscribedAudio oUpdate flags:# pending:0t peer:oPeer msg_id:i transcription_id:l text:s
008c703f userStatusOffline oUserStatus was_online:i
009fd736 auth.sentCodeTypeFirebaseSms oauth.SentCodeType flags:# nonce:0b play_integrity_project_id:2l play_integrity_nonce:2b receipt:1s push_timeout:1i length:i
00be3dfa secureValueErrorFrontSide oSecureValueError type:oSecureValueType file_hash:b text:s
00c16f15 transcriptionModel oTranscriptionModel document:oDocument languages:vs version:i
00f8ed08 help.peerColors ohelp.PeerColors hash:i colors:vohelp.PeerColorOption
01190cf1 inputQuickReplyShortcutId oInputQuickReplyShortcut shortcut_id:i
0194cb3b inputBusinessGreetingMessage oInputBusinessGreetingMessage shortcut_id:i recipients:oInputBusinessRecipients no_activity_days:i
01a9fbfc textMentionName oRichText text:oRichText user_id:l
01c641c2 webPageAttributeStarGiftAuction oWebPageAttribute gift:oStarGift end_date:i
01eb3758 help.userInfo ohelp.UserInfo message:s entities:voMessageEntity author:s date:i
01f2bf4a publicForwardMessage oPublicForward message:oMessage
021e1ad6 photoCachedSize oPhotoSize type:s w:i h:i bytes:b
023f109b forumTopicDeleted oForumTopic id:i
027477b4 secureRequiredTypeOneOf oSecureRequiredType types:voSecureRequiredType
028703c8 inputStickerSetAnimatedEmoji oInputStickerSet
02cc6383 channelAdminLogEventActionToggleForum oChannelAdminLogEventAction new_value:B
02e16c98 inputStarGiftAuction oInputStarGiftAuction gift_id:l
02ff29d3 textBotCommand oRichText text:oRichText
031224c3 messageActionChatJoinedByLink oMessageAction inviter_id:l
03173d78 updates.getChannelDifference qoupdates.ChannelDifference flags:# force:0t channel:oInputChannel filter:oChannelMessagesFilter pts:i limit:i
031f9590 pageBlockSlideshow oPageBlock items:voPageBlock caption:oPageCaption
032c3e77 inputGameID oInputGame id:l access_hash:l
033ed001 connectedBot oConnectedBot flags:# bot_id:l recipients:oBusinessBotRecipients rights:oBusinessBotRights device:0s date:1i location:2s
034b8621 textMarked oRichText text:oRichText
0352dafa inputPrivacyKeyPhoneNumber oInputPrivacyKey
0360d5d2 chatParticipantAdmin oChatParticipant flags:# user_id:l inviter_id:l date:i rank:0s
037c9330 inputMediaUploadedDocument oInputMedia flags:# nosound_video:3t force_file:4t spoiler:5t file:oInputFile thumb:2oInputFile mime_type:s attributes:voDocumentAttribute stickers:0voInputDocument video_cover:6oInputPhoto video_timestamp:7i ttl_seconds:1i
03c610bd richButtonStyle oRichButtonStyle flags:# bg_primary:0t bg_danger:1t bg_success:2t link:3t
]],
[1] = [[

0438865b inputStickeredMediaDocument oInputStickeredMedia id:oInputDocument
04493bff messages.widgetPublicData omessages.WidgetPublicData hash:l data:s period:i
049ee584 invoice oInvoice flags:# test:0t name_requested:1t phone_requested:2t email_requested:3t shipping_address_requested:4t flexible:5t phone_to_provider:6t email_to_provider:7t recurring:9t currency:s prices:voLabeledPrice max_tip_amount:8l suggested_tip_amounts:8vl terms_url:10s subscription_period:11i
04c4d4ce inputStickerSetEmojiGenericAnimations oInputStickerSet
0509113f attachMenuPeerTypeChat oAttachMenuPeerType
050a9839 requirementToContactEmpty oRequirementToContact
050c7ac8 channelAdminLogEventActionChangeLinkedChat oChannelAdminLogEventAction prev_value:l new_value:l
051846fd botInlineMessageMediaGeo oBotInlineMessage flags:# geo:oGeoPoint heading:0i period:1i proximity_notification_radius:3i reply_markup:2oReplyMarkup
05416d58 starsSubscriptionPricing oStarsSubscriptionPricing period:i amount:l
05492a13 updateUserPhone oUpdate user_id:l phone:s
0598a92a inputGroupCallStream oInputFileLocation flags:# call:oInputGroupCall time_ms:l scale:i video_channel:0i video_quality:0i
062cc1bc walletTransactionPeerAddress oWalletTransactionPeer flags:# address:s domain:0s
0637b7ed topPeerCategoryCorrespondents oTopPeerCategory
0652c1c5 messageEntityDiffDelete oMessageEntity offset:i length:i
0656ac4b channelParticipantsSearch oChannelParticipantsFilter q:s
068e9916 auth.loginTokenMigrateTo oauth.LoginToken dc_id:i token:b
0697102b quickReply oQuickReply shortcut_id:i shortcut:s top_message:i count:i
0697f414 privacyKeyVoiceMessages oPrivacyKey
06e425c4 secureValueTypeDriverLicense oSecureValueType
06ed998c auth.codeTypeFragmentSms oauth.CodeType
07141dbf inputEmojiStatusCollectible oEmojiStatus flags:# collectible_id:l until:0i
0773c080 inputAiComposeToneID oInputAiComposeTone id:l access_hash:l
07761198 updateChatParticipants oUpdate participants:oChatParticipants
07b68920 updateChannelViewForumAsMessages oUpdate channel_id:l enabled:B
07c52f53 updates.differenceSlice oupdates.Difference flags:# topics:0voForumTopic new_messages:voMessage new_encrypted_messages:voEncryptedMessage other_updates:voUpdate chats:voChat users:voUser intermediate_state:oupdates.State
07df587c updateBotEditBusinessMessage oUpdate flags:# connection_id:s message:oMessage reply_to_message:0oMessage qts:i
]],
[2] = [[

081ccf4f textImage oRichText document_id:l w:i h:i
08736a09 channels.getFullChannel qomessages.ChatFull channel:oInputChannel
08a4d87a help.promoData ohelp.PromoData flags:# proxy:0t expires:i peer:3oPeer psa_type:1s psa_message:2s pending_suggestions:vs dismissed_suggestions:vs custom_pending_suggestion:4oPendingSuggestion chats:voChat users:voUser
08cbec07 messageMediaDice oMessageMedia flags:# value:i emoticon:s game_outcome:0omessages.EmojiGameOutcome
08d6e475 payments.starGiftOnchainOfferTxInitState opayments.StarGiftOnchainOfferTxInitState code:b data:b
0923d8d1 inputInvoiceStarGiftDropOriginalDetails oInputInvoice stargift:oInputSavedStarGift
093bcf34 emojiGroupPremium oEmojiGroup title:s icon_emoji_id:l
096a18d5 upload.file oupload.File type:ostorage.FileType mtime:i bytes:b
096b2aec pageBlockHeading2 oPageBlock text:oRichText
09c469cd inputBusinessIntro oInputBusinessIntro flags:# title:s description:s sticker:0oInputDocument
09cb7759 updateBotMessageReactions oUpdate peer:oPeer msg_id:i date:i reactions:voReactionCount qts:i
09d05049 userStatusEmpty oUserStatus
0a1321f3 botCommandScopePeerUser oBotCommandScope peer:oInputPeer user_id:oInputUser
0a339f0b messageReactions oMessageReactions flags:# min:0t can_see_list:2t reactions_as_tags:3t results:voReactionCount recent_reactions:1voMessagePeerReaction top_reactors:4voMessageReactor
0a4f63c0 storage.filePng ostorage.FileType
0a5c48fa feed.hiddenChannels ofeed.HiddenChannels count:i items:vofeed.HiddenChannel chats:voChat users:voUser next_offset:s
0a617e7b botInlineMessageRichMessage oBotInlineMessage flags:# reply_markup:2oReplyMarkup rich_message:oRichMessage
0a7f6bbb channels.getChannels qomessages.Chats id:voInputChannel
0a8eb2be inputReportReasonIllegalDrugs oReportReason
0aa021e5 starGiftAuctionRoundExtendable oStarGiftAuctionRound num:i duration:i extend_top:i extend_window:i
0aa1c39f inputPaymentCredentialsApplePay oInputPaymentCredentials payment_data:oDataJSON
0ade1591 contacts.blocked ocontacts.Blocked blocked:voPeerBlocked chats:voChat users:voUser
0ae30253 messageRange oMessageRange min_id:i max_id:i
0b17f890 messages.recentStickersNotModified omessages.RecentStickers
0b783982 updateGroupCallConnection oUpdate flags:# presentation:0t params:oDataJSON
0ba52007 inputPrivacyValueDisallowContacts oInputPrivacyRule
0bb2d201 updateStickerSetsOrder oUpdate flags:# masks:0t emojis:1t order:vl
0bd915c0 starsTopupOption oStarsTopupOption flags:# extended:1t stars:l store_product:0s currency:s amount:l
]],
[3] = [[

0c5181ac exportedChatlistInvite oExportedChatlistInvite flags:# title:s url:s peers:voPeer
0c94511c webViewMessageSent oWebViewMessageSent flags:# msg_id:0oInputBotInlineMessageID
0ca71d64 bots.previewInfo obots.PreviewInfo media:voBotPreviewMedia lang_codes:vs
0cde3739 inputStickerSetAnimatedEmojiAnimations oInputStickerSet
0d09e07b inputPrivacyValueAllowContacts oInputPrivacyRule
0d54b65d messages.foundStickerSetsNotModified omessages.FoundStickerSets
0d91a548 users.getUsers qvoUser id:voInputUser
0d999256 messageActionTopicCreate oMessageAction flags:# title_missing:1t title:s icon_color:i icon_emoji_id:0l
0da082fe videoSizeStickerMarkup oVideoSize stickerset:oInputStickerSet sticker_id:l background_colors:vi
0dc27582 onrampProviderInfo oOnrampProviderInfo flags:# supports_base_currencies:0t supports_limits:1t supports_quote:2t id:s name:s crypto_currencies:vs
0e0310d7 help.recentMeUrls ohelp.RecentMeUrls urls:voRecentMeUrl chats:voChat users:voUser
0e0c35af inputAiComposeToneSingleUse oInputAiComposeTone custom_prompt:s
0e17e23c photoSizeEmpty oPhotoSize type:s
0e1f6896 wallet.tonConnectSessions owallet.TonConnectSessions sessions:voTonConnectSession
0e306d3a messages.readHistory qomessages.AffectedMessages peer:oInputPeer max_id:i
0e3b2d0c inlineQueryPeerTypeBotPM oInlineQueryPeerType
0e5af939 messageReplyStoryHeader oMessageReplyHeader peer:oPeer story_id:i
0e6b76ae channelAdminLogEventActionChangeLocation oChannelAdminLogEventAction prev_value:oChannelLocation new_value:oChannelLocation
0e8e37e5 suggestedPost oSuggestedPost flags:# accepted:1t rejected:2t price:3oStarsAmount schedule_date:0i
0ea80490 account.simBindState oaccount.SimBindState flags:# bound:0t primary:1t weak:2t required:4t restricted:5t until_date:3i
0efa0194 joinChatBotResultDeclined oJoinChatBotResult
0f18bd73 walletStakingActionWithdraw oWalletStakingAction
0f4e4e5a updateChannelTooLong oUpdate flags:# channel_id:l pts:0i last_msg_id:1i last_msg_date:1i
]],
[4] = [[

104fc872 ephemeral.welcomeMessages oephemeral.WelcomeMessages hash:l messages:voEphemeralMessage
1081464c storage.fileWebp ostorage.FileType
10ab6dc7 chatlists.exportedInvites ochatlists.ExportedInvites invites:voExportedChatlistInvite chats:voChat users:voUser
10e6e3a6 chatlists.exportedChatlistInvite ochatlists.ExportedChatlistInvite filter:oDialogFilter invite:oExportedChatlistInvite
1117dd5f geoPointEmpty oGeoPoint
1142bd56 savedPhoneContact oSavedContact phone:s first_name:s last_name:s date:i
114ff30d contacts.contactBirthdays ocontacts.ContactBirthdays contacts:voContactBirthday users:voUser
1158fe3e stories.allStoriesNotModified ostories.AllStories flags:# state:s stealth_mode:oStoriesStealthMode
11679fa7 inputBusinessChatLink oInputBusinessChatLink flags:# message:s entities:0voMessageEntity title:1s
11965f3a botInlineResult oBotInlineResult flags:# id:s type:s title:1s description:2s url:3s thumb:4oWebDocument content:5oWebDocument send_message:oBotInlineMessage
11b58939 documentAttributeAnimated oDocumentAttribute
11c1a322 keyboardInlineButton oKeyboardInlineButton flags:# style:10oKeyboardButtonStyle text:s type:oInlineButtonType
120b1ab9 businessWeeklyOpen oBusinessWeeklyOpen start_minute:i end_minute:i
12229264 tonConnectManifest oTonConnectManifest flags:# url:s name:s icon:0oWebDocument
126556c6 tonConnectSession oTonConnectSession flags:# pending:0t closing:1t closed:2t id:l dapp_client_id:s client_id:3s nonce:b manifest:4oTonConnectManifest manifest_error:5i date:i
12b299d4 stickerPack oStickerPack emoticon:s documents:vl
12bcbd9a updateNewEncryptedMessage oUpdate message:oEncryptedMessage qts:i
12c774ad userFull oUserFull flags:# blocked:0t phone_calls_available:4t phone_calls_private:5t can_pin_message:7t has_scheduled:12t video_calls_available:13t voice_messages_forbidden:20t translations_disabled:23t stories_pinned_available:26t blocked_my_stories_from:27t wallpaper_overridden:28t contact_require_premium:29t read_dates_private:30t flags2:# sponsored_enabled:39t can_view_revenue:41t bot_can_manage_emoji_status:42t display_gifts_button:48t noforwards_my_enabled:55t noforwards_peer_enabled:56t unofficial_security_risk:58t id:l about:1s settings:oPeerSettings personal_photo:21oPhoto profile_photo:2oPhoto fallback_photo:22oPhoto notify_settings:oPeerNotifySettings bot_info:3oBotInfo pinned_msg_id:6i common_chats_count:i folder_id:11i ttl_period:14i theme:15oChatTheme private_forward_name:16s bot_group_admin_rights:17oChatAdminRights bot_broadcast_admin_rights:18oChatAdminRights wallpaper:24oWallPaper stories:25oPeerStories business_work_hours:32oBusinessWorkHours business_location:33oBusinessLocation business_greeting_message:34oBusinessGreetingMessage business_away_message:35oBusinessAwayMessage business_intro:36oBusinessIntro birthday:37oBirthday personal_channel_id:38l personal_channel_message:38i stargifts_count:40i starref_program:43oStarRefProgram bot_verification:44oBotVerification send_paid_messages_stars:46l disallowed_gifts:47oDisallowedGiftsSettings stars_rating:49oStarsRating stars_my_pending_rating:50oStarsRating stars_my_pending_rating_date:50i main_tab:52oProfileTab saved_music:53oDocument note:54oTextWithEntities bot_manager_id:57l wallet_card:51owallet.Card share_theme:59oShareTheme bot_profile_widget:60oBotProfileWidget
12cbf0c4 messages.reportSponsoredMessage qochannels.SponsoredMessageReportResult random_id:b option:b
12f12a07 updateBotInlineSend oUpdate flags:# user_id:l query:s geo:0oGeoPoint id:s msg_id:1oInputBotInlineMessageID
131cc67f inputPrivacyValueAllowUsers oInputPrivacyRule users:voInputUser
13567e8a pageBlockUnsupported oPageBlock
13659eb0 starsTransaction oStarsTransaction flags:# refund:3t pending:4t failed:6t gift:10t reaction:11t stargift_upgrade:18t business_transfer:21t stargift_resale:22t posts_search:24t stargift_prepaid_upgrade:25t stargift_drop_original_details:26t phonegroup_message:27t stargift_auction_bid:28t offer:29t id:s amount:oStarsAmount date:i peer:oStarsTransactionPeer title:0s description:1s photo:2oWebDocument transaction_date:5i transaction_url:5s bot_payload:7b msg_id:8i extended_media:9voMessageMedia subscription_period:12i giveaway_post_id:13i stargift:14oStarGift floodskip_number:15i starref_commission_permille:16i starref_peer:17oPeer starref_amount:17oStarsAmount paid_messages:19i premium_gift_months:20i ads_proceeds_from_date:23i ads_proceeds_to_date:23i
137948a5 auth.passwordRecovery oauth.PasswordRecovery email_pattern:s
13e71cbc feedSourcesSettings oFeedSourcesSettings flags:# exclude_archive:0t filter_ids:1vi
]],
[5] = [[

140502d1 updateWebBrowserException oUpdate flags:# delete:1t open_external_browser:0B exception:oWebDomainException
1427a5e1 channelParticipantsBanned oChannelParticipantsFilter q:s
14455871 mediaAreaSuggestedReaction oMediaArea flags:# dark:0t flipped:1t coordinates:oMediaAreaCoordinates reaction:oReaction
145ade0b contact oContact user_id:l mutual:B
147ee23c messages.searchResultsCalendar omessages.SearchResultsCalendar flags:# inexact:0t count:i min_date:i min_msg_id:i offset_id_offset:1i periods:voSearchResultsCalendarPeriod messages:voMessage chats:voChat users:voUser
148677e2 topPeerCategoryBotsInline oTopPeerCategory
14b0ed0c phoneCallRequested oPhoneCall flags:# video:6t id:l access_hash:l date:i admin_id:l participant_id:l g_a_hash:b protocol:oPhoneCallProtocol
14b85813 updateBotMenuButton oUpdate bot_id:l button:oBotMenuButton
15031189 pageListOrderedItemText oPageListOrderedItem flags:# checkbox:0t checked:1t num:2s text:oRichText value:3i type:4s
15051f54 photos.photosSlice ophotos.Photos count:i photos:voPhoto users:voUser
1527bcac secureSecretSettings oSecureSecretSettings secure_algo:oSecurePasswordKdfAlgo secure_secret:b secure_secret_id:l
15590068 documentAttributeFilename oDocumentAttribute file_name:s
1592b79d updateWebViewResultSent oUpdate query_id:l
15b37781 updates.channelDifferenceTooLong oupdates.ChannelDifference flags:# final:0t timeout:1i topics:2voForumTopic dialog:oDialog messages:voMessage chats:voChat users:voUser
15cefd00 messageActionChatAddUser oMessageAction users:vl
160544ca inputStorePaymentPremiumGiveaway oInputStorePaymentPurpose flags:# only_new_subscribers:0t winners_are_visible:3t boost_peer:oInputPeer additional_peers:1voInputPeer countries_iso2:2vs prize_description:4s random_id:l until_date:i currency:s amount:l
16115a96 pageBlockRelatedArticles oPageBlock title:oRichText articles:voPageRelatedArticle
161d9628 topPeerCategoryChannels oTopPeerCategory
16605e3e messageActionManagedBotCreated oMessageAction bot_id:l
1662af0b messages.historyImport omessages.HistoryImport id:l
16a4b93c storyItem oStoryItem flags:# pinned:5t public:7t close_friends:8t min:9t noforwards:10t edited:11t contacts:12t selected_contacts:13t out:16t id:i date:i from_id:18oPeer fwd_from:17oStoryFwdHeader expire_date:i caption:0s entities:1voMessageEntity media:oMessageMedia media_areas:14voMediaArea privacy:2voPrivacyRule views:3oStoryViews sent_reaction:15oReaction albums:19vi music:20oDocument
16bf744e sendMessageTypingAction oSendMessageAction
16d8cf0b widgetQueryTypeData oWidgetQueryType flags:# with_wallet:0t
16d9703b contactStatus oContactStatus user_id:l status:oUserStatus
1710f156 updateEncryptedChatTyping oUpdate chat_id:i
1736aece voipModel oVoipModel document:oDocument version:i
173dfaf3 wallet.nftItem owallet.NftItem flags:# collection_address:0s address:s owner_address:s index:s name:1s description:2s image:3oWebDocument image_small:4oWebDocument content_url:5oWebDocument lottie:6oWebDocument attributes:7vowallet.NftAttribute extra:8oDataJSON gift:9oStarGift
1759c560 pageBlockPhoto oPageBlock flags:# spoiler:1t photo_id:l caption:oPageCaption url:0s webpage_id:0l
176f8ba1 sendMessageGeoLocationAction oSendMessageAction
17b7a20b updateAttachMenuBots oUpdate
17c6b5f6 help.support ohelp.Support phone_number:s user:oUser
17d348d2 privacyKeyNoPaidMessages oPrivacyKey
17d493d5 channelForbidden oChat flags:# broadcast:5t megagroup:8t monoforum:10t id:l access_hash:l title:s until_date:16i
17d7f87b account.connectedBots oaccount.ConnectedBots connected_bots:voConnectedBot users:voUser
17db940b botInlineMediaResult oBotInlineResult flags:# id:s type:s photo:0oPhoto document:1oDocument title:2s description:3s send_message:oBotInlineMessage
]],
[6] = [[

1824e40b updateNewStoryReaction oUpdate story_id:i peer:oPeer reaction:oReaction
183040d3 channelAdminLogEventActionParticipantJoin oChannelAdminLogEventAction
1837c364 inputEncryptedFileEmpty oInputEncryptedFile
1839490f messages.sponsoredMessagesEmpty omessages.SponsoredMessages
184b35ce inputPrivacyValueAllowAll oInputPrivacyRule
1871be50 messages.exportedChatInvite omessages.ExportedChatInvite invite:oExportedChatInvite users:voUser
187fa0ca secureValue oSecureValue flags:# type:oSecureValueType data:0oSecureData front_side:1oSecureFile reverse_side:2oSecureFile selfie:3oSecureFile translation:6voSecureFile files:4voSecureFile plain_data:5oSecurePlainData hash:b
18b7a10d dcOption oDcOption flags:# ipv6:0t media_only:1t tcpo_only:2t cdn:3t static:4t this_port_only:5t id:i ip_address:s port:i secret:10b
18cb9f78 help.inviteText ohelp.InviteText message:s
18d1cdc2 botInlineMessageMediaContact oBotInlineMessage flags:# phone_number:s first_name:s last_name:s vcard:s reply_markup:2oReplyMarkup
18e82537 wallet.encryptedSecretPhrasePart owallet.EncryptedSecretPhrasePart data:b
192047dc widgetQueryTypeSignData oWidgetQueryType wallet:oUserWallet sign_data:oDataJSON
19360dc0 updateFolderPeers oUpdate folder_peers:voFolderPeer pts:i pts_count:i
193b4417 inputNotifyUsers oInputNotifyPeer
19420af6 keyboardInlineButtonRow oKeyboardInlineButtonRow buttons:voKeyboardInlineButton
19887601 toncenter.streamingUrl otoncenter.StreamingUrl url:s expires:i
1991b13b bots.popularAppBots obots.PopularAppBots flags:# next_offset:0s users:voUser
199fed96 inputPollAnswer oPollAnswer flags:# text:oTextWithEntities media:0oInputMedia
19a13f71 connectedBotStarRef oConnectedBotStarRef flags:# revoked:1t url:s date:i bot_id:l commission_permille:i duration_months:0i participants:l revenue:l
19c2f763 updates.getDifference qoupdates.Difference flags:# pts:i pts_limit:1i pts_total_limit:0i date:i qts:i qts_limit:2i
1a8afc7e groupCallMessage oGroupCallMessage flags:# from_admin:1t id:i from_id:oPeer date:i message:oTextWithEntities paid_message_stars:0l
1abfb575 inputDocument oInputDocument id:l access_hash:l file_reference:b
1b03f006 channelParticipantLeft oChannelParticipant peer:oPeer
1b0e4f07 starsRating oStarsRating flags:# level:i current_level_stars:l stars:l next_level_stars:0l
1b2286b8 reactionEmoji oReaction emoticon:s
1b287353 messageActionSecureValuesSentMe oMessageAction values:voSecureValue credentials:oSecureCredentialsEncrypted
1b3f4df7 updateEditChannelMessage oUpdate message:oMessage pts:i pts_count:i
1b7907ae channelAdminLogEventActionToggleInvites oChannelAdminLogEventAction new_value:B
1bb00451 inputMessagesFilterPinned oMessagesFilter
1bd54456 channelParticipant oChannelParticipant flags:# user_id:l date:i subscription_until_date:0i rank:2s
1bf335b9 updateStoryID oUpdate id:i random_id:l
]],
[7] = [[

1c199183 account.wallPapersNotModified oaccount.WallPapers
1c570ed1 webDocument oWebDocument url:s access_hash:l size:i mime_type:s attributes:voDocumentAttribute
1c6e1c11 chatPhoto oChatPhoto flags:# has_video:0t photo_id:l stripped_thumb:1b dc_id:i
1ca48f57 inputChatPhotoEmpty oInputChatPhoto
1cc6e91f inputSingleMedia oInputSingleMedia flags:# media:oInputMedia random_id:l message:s entities:0voMessageEntity
1ccb966a textPhone oRichText text:oRichText phone:s
1cd7bf0d inputPhotoEmpty oInputPhoto
1cf671a0 inputStickerSetTonGifts oInputStickerSet
1d1b1245 inputAppEvent oInputAppEvent time:d type:s peer:l data:oJSONValue
1d73e7ea messages.messages omessages.Messages messages:voMessage topics:voForumTopic chats:voChat users:voUser
1d741ef7 inputStorePaymentStarsGift oInputStorePaymentPurpose user_id:oInputUser stars:l currency:s amount:l
1d998733 contactBirthday oContactBirthday contact_id:l birthday:oBirthday
1da448e2 inputUserFromMessage oInputUser peer:oInputPeer msg_id:i user_id:l
1dab80b7 payments.starsRevenueWithdrawalUrl opayments.StarsRevenueWithdrawalUrl url:s
1e109708 account.paidMessagesRevenue oaccount.PaidMessagesRevenue stars_amount:l
1e148390 pageBlockKicker oPageBlock text:oRichText
1e1c7c45 encryptedChatDiscarded oEncryptedChat flags:# history_deleted:0t id:i
1e22c78d inputReportReasonViolence oReportReason
1e297bfa updateMessageReactions oUpdate flags:# peer:oPeer msg_id:i top_msg_id:0i saved_peer_id:1oPeer reactions:oMessageReactions
1e36fded inputPhoneCall oInputPhoneCall id:l access_hash:l
1e76a78c topPeerCategoryPhoneCalls oTopPeerCategory
1e8caaeb postAddress oPostAddress street_line1:s street_line2:s city:s state:s country_iso2:s post_code:s
1ea2fda7 updateBusinessBotCallbackQuery oUpdate flags:# query_id:l user_id:l connection_id:s message:oMessage reply_to_message:2oMessage chat_instance:l data:0b
1ecafa10 inputInvoiceStarGiftAuctionBid oInputInvoice flags:# hide_name:0t update_bid:2t peer:3oInputPeer gift_id:l bid_amount:l message:1oTextWithEntities
1f01c757 starGiftAttributeIdBackdrop oStarGiftAttributeId backdrop_id:i
1f040578 auth.cancelCode qB phone_number:s phone_code_hash:s
1f0c1ad9 paidReactionPrivacyAnonymous oPaidReactionPrivacy
1f2b0afd updateNewMessage oUpdate message:oMessage pts:i pts_count:i
1f307eb7 account.savedRingtoneConverted oaccount.SavedRingtone document:oDocument
1fa01357 inputAiComposeToneSlug oInputAiComposeTone slug:s
1fad68cd channelAdminLogEvent oChannelAdminLogEvent id:l date:i user_id:l action:oChannelAdminLogEventAction
1fb33026 help.getNearestDc qoNearestDc
1fd6f6c1 pageBlockOrderedList oPageBlock flags:# reversed:2t items:voPageListOrderedItem start:0i type:1s
1fe9a9bf inputAiComposeToneDefault oInputAiComposeTone tone:s
]],
[8] = [[

2000a518 privacyKeyBirthday oPrivacyKey
20212ca8 photos.photo ophotos.Photo photo:oPhoto users:voUser
204bd158 phone.exportedGroupCallInvite ophone.ExportedGroupCallInvite link:s
20529438 updateUser oUpdate user_id:l
206ad49e paidReactionPrivacyDefault oPaidReactionPrivacy
206ae6d1 inputStarsTransaction oInputStarsTransaction flags:# refund:0t id:s
2085c238 inputSavedStarGiftSlug oInputSavedStarGift slug:s
208e68c9 inputMessageEntityMentionName oMessageEntity offset:i length:i user_id:oInputUser
209b82db channelLocation oChannelLocation geo_point:oGeoPoint address:s
20bcbba1 updateNewEphemeralMessage oUpdate message:oEphemeralMessage
21108ff7 businessRecipients oBusinessRecipients flags:# existing_chats:0t new_chats:1t contacts:2t non_contacts:3t exclude_selected:5t users:4vl
211a1788 webPageEmpty oWebPage flags:# id:l url:0s
21461b5d privacyValueAllowBots oPrivacyRule
21e753bc upload.webFile oupload.WebFile size:i mime_type:s file_type:ostorage.FileType mtime:i bytes:b
21ec5a5f securePlainEmail oSecurePlainData email:s
221bb5e4 todoCompletion oTodoCompletion id:i completed_by:oPeer date:i
222600ef messages.exportedChatInviteReplaced omessages.ExportedChatInvite invite:oExportedChatInvite new_invite:oExportedChatInvite users:voUser
2238f214 messageMediaWidget oMessageMedia flags:# is_copy:0t can_query:1t background_query:2t width:i height:i payload:b public_data:3s public_data_hash:3l chat_data:4s widget_id:5l
2244afad communities.peerLinkRequests ocommunities.PeerLinkRequests flags:# total_count:i requests:voCommunityPeerRequest next_offset:0s chats:voChat users:voUser
226ccefb auth.codeTypeFlashCall oauth.CodeType
226e6308 notifyForumTopic oNotifyPeer peer:oPeer top_msg_id:i
2271f2bf inputMediaAreaChannelPost oMediaArea coordinates:oMediaAreaCoordinates channel:oInputChannel msg_id:i
22c44bc8 draftMessageEmpty oDraftMessage flags:# date:0i ai_style:1oInputAiComposeStyle
22ddd30c messages.getReplies qomessages.Messages peer:oInputPeer msg_id:i offset_id:i offset_date:i add_offset:i limit:i max_id:i min_id:i hash:l
23209745 channelAdminLogEventActionStartGroupCall oChannelAdminLogEventAction call:oInputGroupCall
2331b22d photoEmpty oPhoto id:l
2366665c updateEditForumTopic oUpdate flags:# peer:oPeer topic_id:i title:0s icon_emoji_id:1l closed:2B hidden:3B
236df622 emojiKeywordDeleted oEmojiKeyword keyword:s emoticons:vs
23734b06 encryptedMessageService oEncryptedMessage random_id:l chat_id:i date:i bytes:b
2390fe44 auth.sentCodeSuccess oauth.SentCode authorization:oauth.Authorization
23e91ba3 botPreviewMedia oBotPreviewMedia date:i media:oMessageMedia
]],
[9] = [[

243e1c66 sendMessageUploadRoundAction oSendMessageAction progress:i
2441c84b peerSettings oPeerSettings flags:# report_spam:0t add_contact:1t block_contact:2t share_contact:3t need_contacts_exception:4t report_geo:5t autoarchived:7t invite_members:8t request_chat_broadcast:10t business_bot_paused:11t business_bot_can_reply:12t spam:21t geo_distance:6i request_chat_title:9s request_chat_date:9i business_bot_id:13l business_bot_manage_url:13s charge_paid_message_stars:14l registration_month:15s phone_country:16s name_change_date:17i photo_change_date:18i bot_inviter_id:19l bot_owner_id:20l
24596d41 inputQuickReplyShortcut oInputQuickReplyShortcut shortcut:s
24c26789 textAutoPhone oRichText text:oRichText
24ece61c inputSimBindDiagnosticSubscription oInputSimBindDiagnosticSubscription flags:# subscription_id:i slot_index:0i sim_state:1i home_mcc_mnc:2s
250dbaf8 starsTransactionPeerPremiumBot oStarsTransactionPeer
257e962b premiumGiftCodeOption oPremiumGiftCodeOption flags:# users:i months:i store_product:0s store_quantity:1i currency:s amount:l
25972bcb sendMessageEmojiInteraction oSendMessageAction emoticon:s msg_id:i interaction:oDataJSON
25f324f7 updateChannelReadMessagesContents oUpdate flags:# channel_id:l top_msg_id:0i saved_peer_id:1oPeer messages:vi
2613f896 pageBlockBlockquoteBlocks oPageBlock flags:# collapsed:0t blocks:voPageBlock caption:oRichText
26219a58 help.peerColorSet ohelp.PeerColorSet colors:vi
2633421b chatFull oChatFull flags:# can_set_username:7t has_scheduled:8t translations_disabled:19t has_welcome_messages:21t id:l about:s participants:oChatParticipants chat_photo:2oPhoto notify_settings:oPeerNotifySettings exported_invite:13oExportedChatInvite bot_info:3voBotInfo pinned_msg_id:6i folder_id:11i call:12oInputGroupCall ttl_period:14i groupcall_default_join_as:15oPeer theme_emoticon:16s requests_pending:17i recent_requesters:17vl available_reactions:18oChatReactions reactions_limit:20i
2661bf09 updatePhoneCallSignalingData oUpdate phone_call_id:l data:b
269e3643 messages.viewSponsoredMessage qB random_id:b
26ae0971 channelAdminLogEventActionToggleSignatures oChannelAdminLogEventAction new_value:B
26b5dde6 messages.messageEditData omessages.MessageEditData flags:# caption:0t
26ffde7d updateDialogFilter oUpdate flags:# id:i filter:0oDialogFilter
278f2868 channelAdminLogEventActionSendMessage oChannelAdminLogEventAction message:oMessage
27bb1adc inputNotifyCommunity oInputNotifyPeer community:oInputChannel
27bcbbfc inputPeerChannel oInputPeer channel_id:l access_hash:l
]],
[10] = [[

28373599 updateUserEmojiStatus oUpdate user_id:l emoji_status:oEmojiStatus
283bd312 updateBotPurchasedPaidMedia oUpdate user_id:l payload:s qts:i
28a20571 messageEntityCode oMessageEntity offset:i length:i
28ecf961 help.termsOfServiceUpdate ohelp.TermsOfServiceUpdate expires:i terms_of_service:ohelp.TermsOfService
2955bc38 inlineButtonTypeCallback oInlineButtonType flags:# requires_password:0t data:b
29562865 chatEmpty oChat id:l
2979eeb2 langPackStringDeleted oLangPackString key:s
2999beed stats.pollStats ostats.PollStats votes_graph:oStatsGraph
29be5899 inputTakeoutFileLocation oInputFileLocation
29d0f5ee inputStickerSetEmojiDefaultStatuses oInputStickerSet
29ee847a messages.search qomessages.Messages flags:# peer:oInputPeer q:s from_id:0oInputPeer saved_peer_id:2oInputPeer saved_reaction:3voReaction top_msg_id:1i filter:oMessagesFilter min_date:i max_date:i offset_id:i add_offset:i limit:i max_id:i min_id:i hash:l
2a17bf5c updateUserTyping oUpdate flags:# user_id:l top_msg_id:0i action:oSendMessageAction
2a3dc7ac groupCallParticipant oGroupCallParticipant flags:# muted:0t left:1t can_self_unmute:2t just_joined:4t versioned:5t min:8t muted_by_you:9t volume_by_admin:10t self:12t video_joined:15t peer:oPeer date:i active_date:3i source:i volume:7i about:11s raise_hand_rating:13l video:6oGroupCallParticipantVideo presentation:14oGroupCallParticipantVideo paid_stars_total:16l
2ad93719 messages.dialogFilters omessages.DialogFilters flags:# tags_enabled:0t filters:voDialogFilter
2aee9191 smsjobs.status osmsjobs.Status flags:# allow_international:0t recent_sent:i recent_since:i recent_remains:i total_sent:i total_since:i last_gift_slug:1s terms_url:s
2b96cd1b account.emailVerified oaccount.EmailVerified email:s
2ba1f5ce help.peerColorsNotModified ohelp.PeerColors
2be0dfa4 jsonNumber oJSONValue value:d
]],
[11] = [[

2c084dc1 updateStoriesStealthMode oUpdate stealth_mode:oStoriesStealthMode
2c221edd messages.dhConfig omessages.DhConfig g:i p:b version:i random:b
2c8f2a25 messageActionSuggestBirthday oMessageAction birthday:oBirthday
2ca4fdf8 privacyKeyStarGiftsAutoSave oPrivacyKey
2cb51097 messages.favedStickers omessages.FavedStickers hash:l packs:voStickerPack stickers:voDocument
2dbf3432 phone.groupCallStreamRtmpUrl ophone.GroupCallStreamRtmpUrl url:s key:s
2dc173c8 inputEncryptedFileBigUploaded oInputEncryptedFile id:l parts:i key_fingerprint:i
2dd14edc stickerSet oStickerSet flags:# archived:1t official:2t masks:3t emojis:7t text_color:9t channel_emoji_status:10t creator:11t installed_date:0i id:l access_hash:l title:s short_name:s thumbs:4voPhotoSize thumb_dc_id:4i thumb_version:4i thumb_document_id:8l count:i hash:i
2de11aae emojiStatusEmpty oEmojiStatus
2df5fc0a channelAdminLogEventActionDefaultBannedRights oChannelAdminLogEventAction prev_banned_rights:oChatBannedRights new_banned_rights:oChatBannedRights
2dfdd993 messages.dialogs omessages.Dialogs flags:# topics:0voForumTopic dialogs:voDialog messages:voMessage chats:voChat users:voUser
2e59d922 inputReportReasonPornography oReportReason
2e6eab1a starsSubscription oStarsSubscription flags:# canceled:0t can_refulfill:1t missing_balance:2t bot_canceled:7t id:s peer:oPeer until_date:i pricing:oStarsSubscriptionPricing chat_invite_hash:3s title:4s photo:5oWebDocument invoice_slug:6s
2e94c3e7 webPageAttributeStory oWebPageAttribute flags:# peer:oPeer id:i story:0oStoryItem
2ea2c0d4 auth.authorization oauth.Authorization flags:# setup_password_required:1t otherwise_relogin_days:1i tmp_sessions:0i future_auth_token:2b user:oUser
2eb1b658 starGiftAttributeCounter oStarGiftAttributeCounter attribute:oStarGiftAttributeId count:i
2ec0533f messageMediaVenue oMessageMedia geo:oGeoPoint title:s address:s provider:s venue_id:s venue_type:s
2ed82995 payments.starGifts opayments.StarGifts hash:i gifts:voStarGift chats:voChat users:voUser
2eeed1c4 starGiftAuctionUserState oStarGiftAuctionUserState flags:# returned:1t bid_amount:0l bid_date:0i min_bid_amount:0l bid_peer:0oPeer acquired_count:i
2f2ba99f updateChannelWebPage oUpdate channel_id:l webpage:oWebPage pts:i pts_count:i
2f2f21bf updateReadHistoryOutbox oUpdate peer:oPeer max_id:i pts:i pts_count:i
2f453e49 inputPrivacyValueAllowCloseFriends oInputPrivacyRule
2f58683c pageListItemText oPageListItem flags:# checkbox:0t checked:1t text:oRichText
2f65c8e4 dialogPeerCommunity oDialogPeer community_id:l
2f67a72f keyboardButton oKeyboardButton flags:# style:10oKeyboardButtonStyle text:s type:oButtonType
2f6cb2ab botCommandScopeDefault oBotCommandScope
2fe601d3 channelParticipantCreator oChannelParticipant flags:# user_id:l admin_rights:oChatAdminRights rank:0s
2ffe2f7a messageActionConferenceCall oMessageAction flags:# missed:0t active:1t video:4t call_id:l duration:2i other_participants:3voPeer
]],
[12] = [[

30535af5 phoneCall oPhoneCall flags:# p2p_allowed:5t video:6t conference_supported:8t id:l access_hash:l date:i admin_id:l participant_id:l g_a_or_b:b key_fingerprint:l protocol:oPhoneCallProtocol connections:voPhoneConnection start_date:i custom_parameters:7oDataJSON
3081ed9d inlineQueryPeerTypeSameBotPM oInlineQueryPeerType
30a6ec7e messages.stickers omessages.Stickers hash:l stickers:voDocument
30d9743c currencyRate oCurrencyRate currency:s rate:d
30f443db updateRecentEmojiStatuses oUpdate
310240cc auctionBidLevel oAuctionBidLevel pos:i amount:l date:i
313a9547 starGift oStarGift flags:# limited:0t sold_out:1t birthday:2t require_premium:7t limited_per_user:8t peer_color_available:10t auction:11t new:14t id:l sticker:oDocument stars:l availability_remains:0i availability_total:0i availability_resale:4l convert_stars:l first_sale_date:1i last_sale_date:1i upgrade_stars:3l resell_min_stars:4l title:5s released_by:6oPeer per_user_total:8i per_user_remains:8i locked_until_date:9i auction_slug:11s gifts_per_round:11i auction_start_date:11i upgrade_variants:12i background:13oStarGiftBackground
313bc7f8 updateShortMessage oUpdates flags:# out:1t mentioned:4t media_unread:5t silent:13t id:i user_id:l message:s pts:i pts_count:i date:i fwd_from:2oMessageFwdHeader via_bot_id:11l reply_to:3oMessageReplyHeader entities:7voMessageEntity ttl_period:25i
31518e9b messageActionRequestedPeer oMessageAction button_id:i peers:voPeer
315a4974 users.usersSlice ousers.Users count:i users:voUser
31bb5d52 channelAdminLogEventActionChangeWallpaper oChannelAdminLogEventAction prev_value:oWallPaper new_value:oWallPaper
31bd492d messages.messageReactionsList omessages.MessageReactionsList flags:# count:i reactions:voMessagePeerReaction chats:voChat users:voUser next_offset:0s
31c24808 updateStickerSets oUpdate flags:# masks:0t emojis:1t
31c48347 messageActionGiftCode oMessageAction flags:# via_giveaway:0t unclaimed:5t boost_peer:1oPeer days:i slug:s currency:2s amount:2l crypto_currency:3s crypto_amount:3l message:4oTextWithEntities
31cad303 webPageAttributeStarGiftCollection oWebPageAttribute icons:voDocument
3259950a messages.savedReactionTags omessages.SavedReactionTags tags:voSavedReactionTag hash:l
32ca960f messageEntitySpoiler oMessageEntity offset:i length:i
32da9e9c inputStickerSetItem oInputStickerSetItem flags:# document:oInputDocument emoji:s mask_coords:0oMaskCoords keywords:1s
3334b0f0 inputSecureFileUploaded oInputSecureFile id:l parts:i md5_checksum:s file_hash:b secret:b
3354678f updatePtsChanged oUpdate
3380c786 inputBotInlineMessageMediaAuto oInputBotInlineMessage flags:# invert_media:3t message:s entities:1voMessageEntity reply_markup:2oReplyMarkup
339bef6c requestPeerTypeBroadcast oRequestPeerType flags:# creator:0t has_username:3B user_admin_rights:1oChatAdminRights bot_admin_rights:2oChatAdminRights
33db32f8 messages.translateResult omessages.TranslatedText result:voTextWithEntities
33f0ea47 secureCredentialsEncrypted oSecureCredentialsEncrypted data:b hash:b secret:b
]],
[13] = [[

3407e51b stickerSetMultiCovered oStickerSetCovered set:oStickerSet covers:voDocument
3417d728 inputPaymentCredentials oInputPaymentCredentials flags:# save:0t data:oDataJSON
34566b6a pageTableCell oPageTableCell flags:# header:0t align_center:3t align_right:4t valign_middle:5t valign_bottom:6t text:7oRichText colspan:1i rowspan:2i
3458f9c8 chatThemeUniqueGift oChatTheme gift:oStarGift theme_settings:voThemeSettings
34636dd8 secureValueErrorTranslationFiles oSecureValueError type:oSecureValueType file_hash:vb text:s
34a2f297 users.savedMusic ousers.SavedMusic count:i documents:voDocument
34c3bb53 channelParticipantAdmin oChannelParticipant flags:# can_edit:0t self:1t user_id:l inviter_id:1l promoted_by:l date:i admin_rights:oChatAdminRights rank:2s
34e46ca8 walletStakingActionWithdrawPending oWalletStakingAction
34e793f1 inputInvoiceChatInviteSubscription oInputInvoice hash:s
34f87469 messageActionGramTransfer oMessageAction flags:# comment_encrypted:1t amount:l peer_address:s transaction_id:s comment:0s onramp_provider_name:2s
3504914f updateDialogFilters oUpdate
354a9b09 botInlineMessageMediaInvoice oBotInlineMessage flags:# shipping_address_requested:1t test:3t title:s description:s photo:0oWebDocument currency:s total_amount:l reply_markup:2oReplyMarkup
35553762 textAnchor oRichText text:oRichText name:s
35a95cb9 inputPeerChat oInputPeer chat_id:l
35e410a8 messages.stickerSetInstallResultArchive omessages.StickerSetInstallResult sets:voStickerSetCovered
3630b85a sendMessageTextDraftAction oSendMessageAction flags:# can_stop:0t keep_on_stop:1t random_id:l text:oTextWithEntities
363293ae dialogFilterDefault oDialogFilter
36437737 starGiftAttributeRarity oStarGiftAttributeRarity permille:i
3645230a pollAnswerVoters oPollAnswerVoters flags:# chosen:0t correct:1t option:b voters:2i recent_voters:2voPeer
36585ea4 messages.botCallbackAnswer omessages.BotCallbackAnswer flags:# alert:1t has_url:3t native_ui:4t message:0s url:2s cache_time:i
3660c311 phoneCallAccepted oPhoneCall flags:# video:6t id:l access_hash:l date:i admin_id:l participant_id:l g_b:b protocol:oPhoneCallProtocol
36c6019a peerChat oPeer chat_id:l
36f8c871 documentEmpty oDocument id:l
37257e99 inputPeerPhotoFileLocation oInputFileLocation flags:# big:0t peer:oInputPeer photo_id:l
372efcd0 wallPaperSettings oWallPaperSettings flags:# blur:1t motion:2t background_color:0i second_background_color:4i third_background_color:5i fourth_background_color:6i intensity:3i rotation:4i emoticon:7s
37381085 mediaAreaUrl oMediaArea coordinates:oMediaAreaCoordinates url:s
374fa7ad payments.checkCanSendGiftResultOk opayments.CheckCanSendGiftResult
3751b49e inputMessagesFilterMusic oMessagesFilter
37c1011c chatPhotoEmpty oChatPhoto
]],
[14] = [[

3823cc40 inputPrivacyKeyAbout oInputPrivacyKey
38641628 messages.stickerSetInstallResultSuccess omessages.StickerSetInstallResult
38e79fde chatParticipant oChatParticipant flags:# user_id:l inviter_id:l date:i rank:0s
38fa3ba3 pageBlockDocument oPageBlock document_id:l caption:oPageCaption
38fe25b7 updateEncryptedMessagesRead oUpdate chat_id:i max_date:i date:i
390d5c5e auth.loginTokenSuccess oauth.LoginToken authorization:oauth.Authorization
39491cc8 privacyKeyPhoneP2P oPrivacyKey
394e7f21 payments.starsRevenueAdsAccountUrl opayments.StarsRevenueAdsAccountUrl url:s
396ca5fc stats.broadcastStats ostats.BroadcastStats period:oStatsDateRangeDays followers:oStatsAbsValueAndPrev views_per_post:oStatsAbsValueAndPrev shares_per_post:oStatsAbsValueAndPrev reactions_per_post:oStatsAbsValueAndPrev views_per_story:oStatsAbsValueAndPrev shares_per_story:oStatsAbsValueAndPrev reactions_per_story:oStatsAbsValueAndPrev enabled_notifications:oStatsPercentValue growth_graph:oStatsGraph followers_graph:oStatsGraph mute_graph:oStatsGraph top_hours_graph:oStatsGraph interactions_graph:oStatsGraph iv_interactions_graph:oStatsGraph views_by_source_graph:oStatsGraph new_followers_by_source_graph:oStatsGraph languages_graph:oStatsGraph reactions_by_emotion_graph:oStatsGraph story_interactions_graph:oStatsGraph story_reactions_by_emotion_graph:oStatsGraph recent_posts_interactions:voPostInteractionCounters
399674dc messageActionPollDeleteAnswer oMessageAction answer:oPollAnswer
39a51dfb updateNewScheduledMessage oUpdate message:oMessage
39c67432 updateSavedReactionTags oUpdate
39f23300 pageBlockCover oPageBlock cover:oPageBlock
3a20ecb8 inputMessagesFilterChatPhotos oMessagesFilter
3a912d4a passwordKdfAlgoSHA256SHA256PBKDF2HMACSHA512iter100000SHA256ModPow oPasswordKdfAlgo salt1:b salt2:b g:i p:b
3aae0528 starGiftAuctionRound oStarGiftAuctionRound num:i duration:i
3b6d152e users.userFull ousers.UserFull full_user:oUserFull chats:voChat users:voUser
3bb3b94a inputPhoto oInputPhoto id:l access_hash:l file_reference:b
3bb842ac outboxReadDate oOutboxReadDate date:i
3bcab5b4 inlineButtonTypeWebView oInlineButtonType url:s
]],
[15] = [[

3c134d7b messageActionSetMessagesTTL oMessageAction flags:# period:i auto_setting_from:0l
3c20629f inlineBotSwitchPM oInlineBotSwitchPM text:s start_param:s
3c27b78f inputPasskeyCredentialPublicKey oInputPasskeyCredential id:s raw_id:s response:oInputPasskeyResponse
3c2884c1 textUrl oRichText text:oRichText url:s webpage_id:l
3c29a3e2 pageBlockThinking oPageBlock text:oRichText
3c4301c0 attachMenuBots oAttachMenuBots hash:l bots:voAttachMenuBot users:voUser
3c4f04d8 botCommandScopeUsers oBotCommandScope
3c5693e9 inputTheme oInputTheme id:l access_hash:l
3c60b621 bots.exportedBotToken obots.ExportedBotToken token:s
3cbc93f8 chatParticipants oChatParticipants chat_id:l participants:voChatParticipant version:i
3cd2a36a textTonAddress oRichText text:oRichText
3d1356f0 payments.starGiftOnchainSalePayload opayments.StarGiftOnchainSalePayload flags:# gasless_available:0t nft_address:s amount:l payload:b
3d662b7b privacyKeyPhoneCall oPrivacyKey
3d6ce850 messages.getSponsoredMessages qomessages.SponsoredMessages flags:# peer:oInputPeer msg_id:0i
3dac6a00 secureValueTypePassport oSecureValueType
3dbb5986 auth.sentCodeTypeApp oauth.SentCodeType length:i
3dcd7a87 inputBotInlineMessageText oInputBotInlineMessage flags:# no_webpage:0t invert_media:3t message:s entities:1voMessageEntity reply_markup:2oReplyMarkup
3dda5451 updateChatParticipantAdd oUpdate chat_id:l user_id:l inviter_id:l date:i version:i
3de1dfed payments.starGiftUpgradePreview opayments.StarGiftUpgradePreview sample_attributes:voStarGiftAttribute prices:voStarGiftUpgradePrice next_prices:voStarGiftUpgradePrice
3ded6320 messageMediaEmpty oMessageMedia
3e050d0f updateQuickReplyMessage oUpdate message:oMessage
3e0b5b6a searchPostsFlood oSearchPostsFlood flags:# query_is_free:0t total_daily:i remains:i wait_till:1i stars_amount:l
3e11affb updates.channelDifferenceEmpty oupdates.ChannelDifference flags:# final:0t pts:i timeout:1i
3e24e573 payments.bankCardData opayments.BankCardData title:s open_urls:voBankCardOpenUrl
3e2793ba messageActionNoForwardsRequest oMessageAction flags:# expired:0t prev_value:B new_value:B
3e3bcf2f channels.sponsoredMessageReportResultAdsHidden ochannels.SponsoredMessageReportResult
3e63935c inputPasskeyResponseRegister oInputPasskeyResponse client_data:oDataJSON attestation_data:b
3e72ba19 auth.logOut qoauth.LoggedOut
3e77f614 inputInvoicePremiumAuthCode oInputInvoice purpose:oInputStorePaymentPurpose
3e7f6847 channelAdminLogEventActionParticipantVolume oChannelAdminLogEventAction participant:oGroupCallParticipant
3e81e078 requestPeerTypeCreateBot oRequestPeerType flags:# bot_managed:0t suggested_name:1s suggested_username:2s
3e85e92c updateDeleteGroupCallMessages oUpdate call:oInputGroupCall messages:vi
3ea23faf walletStakingPrepared owallet.StakingPrepared destination:s value:l body:b
3ea9feb1 channelAdminLogEventActionChangeEmojiStatus oChannelAdminLogEventAction prev_value:oEmojiStatus new_value:oEmojiStatus
3f6d7b68 jsonNull oJSONValue
3fa33fcf inlineButtonTypeUserProfile oInlineButtonType user_id:l
3fb92b5b inputShareThemeGift oShareTheme stargift:oInputSavedStarGift
3fc18057 inputStorePaymentAuthCode oInputStorePaymentPurpose flags:# restore:0t phone_number:s phone_code_hash:s premium_days:i currency:s amount:l
3fc9053b exportedStoryLink oExportedStoryLink link:s
3fd863d1 botCommandScopePeerAdmins oBotCommandScope peer:oInputPeer
3fe268fe inputButtonTypeRequestPeer oButtonType flags:# name_requested:0t username_requested:1t photo_requested:2t button_id:i peer_type:oRequestPeerType max_quantity:i
3fedd339 true oTrue
]],
[16] = [[

40181ffe inputPhotoFileLocation oInputFileLocation id:l access_hash:l file_reference:b thumb_size:s
405fef0d inputMediaInvoice oInputMedia flags:# title:s description:s photo:0oInputWebDocument invoice:oInvoice payload:b provider:3s provider_data:oDataJSON start_param:1s extended_media:2oInputMedia
40bc6f52 storage.filePartial ostorage.FileType
40d13c0e stickerSetFullCovered oStickerSetCovered set:oStickerSet packs:voStickerPack keywords:voStickerKeyword documents:voDocument
410a134e channelAdminLogEventActionExportedInviteRevoke oChannelAdminLogEventAction invite:oExportedChatInvite
4119b95e inputReplyToEphemeralMessage oInputReplyTo id:i
416c56e8 payments.uniqueStarGift opayments.UniqueStarGift gift:oStarGift chats:voChat users:voUser
417bbf11 inputBotInlineMessageMediaVenue oInputBotInlineMessage flags:# geo_point:oInputGeoPoint title:s address:s provider:s venue_id:s venue_type:s reply_markup:2oReplyMarkup
41b3e202 messageActionPaymentRefunded oMessageAction flags:# peer:oPeer currency:s total_amount:l payload:0b charge:oPaymentCharge
41bf109b exportedContactToken oExportedContactToken url:s expires:i
41c87565 privacyValueDisallowChatParticipants oPrivacyRule chats:vl
41cbf256 chat oChat flags:# creator:0t left:2t deactivated:5t call_active:23t call_not_empty:24t noforwards:25t id:l title:s photo:oChatPhoto participants_count:i date:i version:i migrated_to:6oInputChannel admin_rights:14oChatAdminRights default_banned_rights:18oChatBannedRights
41df43fc savedStarGift oSavedStarGift flags:# name_hidden:0t unsaved:5t refunded:9t can_upgrade:10t pinned_to_top:12t upgrade_separate:17t from_id:1oPeer date:i gift:oStarGift message:2oTextWithEntities msg_id:3i saved_id:11l convert_stars:4l upgrade_stars:6l can_export_at:7i transfer_stars:8l can_transfer_at:13i can_resell_at:14i collection_id:15vi prepaid_upgrade_hash:16s drop_original_details_stars:18l gift_num:19i can_craft_at:20i
4203998f messages.translatedRichMessage omessages.TranslatedRichMessage result:voRichMessage
4203c5ef help.countryCode ohelp.CountryCode flags:# country_code:s prefixes:0vs patterns:1vs
4258c205 botMenuButtonCommands oBotMenuButton
42b00348 starGiftAuctionAcquiredGift oStarGiftAuctionAcquiredGift flags:# name_hidden:0t peer:oPeer date:i bid_amount:l round:i pos:i message:1oTextWithEntities gift_num:2i
42e047bb channelAdminLogEventActionDeleteMessage oChannelAdminLogEventAction message:oMessage
42ffd42b privacyKeyAddedByPhone oPrivacyKey
430d3150 sponsoredMessageReportOption oSponsoredMessageReportOption text:s option:b
4322d5a5 wallet.transactions owallet.Transactions flags:# balance:l transactions:voWalletTransaction next_offset:0s chats:voChat users:voUser
4345be73 emailVerifyPurposeLoginSetup oEmailVerifyPurpose phone_number:s phone_code_hash:s
434bd2af channelAdminLogEventActionChangePhoto oChannelAdminLogEventAction prev_photo:oPhoto new_photo:oPhoto
4367daa0 payments.giveawayInfo opayments.GiveawayInfo flags:# participating:0t preparing_results:3t start_date:i joined_too_early_date:1i admin_disallowed_chat_id:2l disallowed_country:4s
43b46b20 defaultHistoryTTL oDefaultHistoryTTL period:i
43c57c48 documentAttributeVideo oDocumentAttribute flags:# round_message:0t supports_streaming:1t nosound:3t duration:d w:i h:i preload_prefix_size:2i video_start_ts:4d video_codec:5s
]],
[17] = [[

4423e6c5 messages.getHistory qomessages.Messages peer:oInputPeer offset_id:i offset_date:i add_offset:i limit:i max_id:i min_id:i hash:l
444a6568 messageActionStarGiftOnchainOffer oMessageAction flags:# accepted:0t declined:1t cancelled:2t expired:3t settled:6t buyer:7t cancelling:8t offer_id:l gift:oStarGift amount:l fee_bps:i expires_at:i offer_address:s buyer_refund:4l fine:5l
445663a7 messages.chatInviteJoinResultOk omessages.ChatInviteJoinResult updates:oUpdates
446972fd messages.getDiscussionMessage qomessages.DiscussionMessage peer:oInputPeer msg_id:i
44747e9a auth.authorizationSignUpRequired oauth.Authorization flags:# terms_of_service:0ohelp.TermsOfService
44ba9dd9 messages.savedDialogsSlice omessages.SavedDialogs count:i dialogs:voSavedDialog messages:voMessage chats:voChat users:voUser
44c1f8e9 inputStickerSetEmojiDefaultTopicIcons oInputStickerSet
44e56023 messages.emojiGameDiceInfo omessages.EmojiGameInfo flags:# game_hash:s prev_stake:l current_streak:i params:vi plays_left:0i
44f6c04e inputMediaWidget oInputMedia flags:# allow_queries:0t shared_widget:1t width:i height:i html:s public_data:2s chat_data:3s
454d2737 userWallet oUserWallet flags:# address:s balance:l public_key:0b state_init:0b
455b853d messageViews oMessageViews flags:# views:0i forwards:1i replies:2oMessageReplies
4576f3f0 attachMenuBotIconColor oAttachMenuBotIconColor name:s color:i
45c1d652 shareThemeBackdropOption oShareThemeBackdropOption backdrop_id:i name:s center_color:i edge_color:i pattern_color:i text_color:i
45d5b021 messageActionGiftStars oMessageAction flags:# currency:s amount:l stars:l crypto_currency:0s crypto_amount:0l transaction_id:1s
4628f6e6 messagePeerVoteMultiple oMessagePeerVote peer:oPeer options:vb date:i
46560264 updateLangPackTooLong oUpdate lang_code:s
467a0766 pageBlockParagraph oPageBlock text:oRichText
46c6e36f payments.starGiftUpgradeAttributes opayments.StarGiftUpgradeAttributes attributes:voStarGiftAttribute
46d840ab channelAdminLogEventActionChangeEmojiStickerSet oChannelAdminLogEventAction prev_stickerset:oInputStickerSet new_stickerset:oInputStickerSet
46e1d13d recentMeUrlUnknown oRecentMeUrl url:s
4792929b messageActionScreenshotTaken oMessageAction
47a971e0 statsURL oStatsURL url:s
47dd8079 messageActionWebViewDataSentMe oMessageAction text:s data:s
]],
[18] = [[

480a59bd walletOnchainGiftActionChangePrice oWalletOnchainGiftAction flags:# old_price:0l new_price:l
481eadfa emojiListNotModified oEmojiList
48222faf inputGeoPoint oInputGeoPoint flags:# lat:d long:d accuracy_radius:0i
4880ed9a updateManagedBot oUpdate user_id:l bot_id:l qts:i
48870999 pageBlockFooter oPageBlock text:oRichText
4899484e messages.votesList omessages.VotesList flags:# count:i votes:voMessagePeerVote chats:voChat users:voUser next_offset:0s
48aaae3c starGiftAttributeIdModel oStarGiftAttributeId document_id:l
48bad7a5 inlineButtonTypeBuy oInlineButtonType
48e246c2 updateStarGiftAuctionState oUpdate gift_id:l state:oStarGiftAuctionState
48e91302 messageActionGiftPremium oMessageAction flags:# currency:s amount:l days:i crypto_currency:0s crypto_amount:0l message:1oTextWithEntities
48f1d94c encryptedChatRequested oEncryptedChat flags:# folder_id:0i id:i access_hash:l date:i admin_id:l participant_id:l g_a:b
4959427a premium.boostsStatus opremium.BoostsStatus flags:# my_boost:2t level:i current_level_boosts:i boosts:i gift_boosts:4i next_level_boosts:0i premium_audience:1oStatsPercentValue boost_url:s prepaid_giveaways:3voPrepaidGiveaway my_boost_slots:2vi
496f379c updateBotInlineQuery oUpdate flags:# query_id:l user_id:l query:s geo:0oGeoPoint peer_type:1oInlineQueryPeerType offset:s
49748553 inputStickerSetEmojiChannelDefaultStatuses oInputStickerSet
49a6549c mediaAreaWeather oMediaArea coordinates:oMediaAreaCoordinates emoji:s temperature_c:d color:i
49b92a26 todoList oTodoList flags:# others_can_append:0t others_can_complete:1t title:oTextWithEntities list:voTodoItem
49e9528f messages.getChats qomessages.Chats id:vl
4a162433 starGiftAttributeIdPattern oStarGiftAttributeId document_id:l
4a27eb2d statsGraphAsync oStatsGraph token:s
4a4ff172 readParticipantDate oReadParticipantDate user_id:l date:i
4a5f5bd9 inputInvoiceStarGiftTransfer oInputInvoice stargift:oInputSavedStarGift to_id:oInputPeer
4a8bfe80 messageActionChatJoinedViaCommunity oMessageAction community_id:l
4a95e84e inputNotifyChats oInputNotifyPeer
4a992157 inputStickeredMediaPhoto oInputStickeredMedia id:oInputPhoto
4af4aff8 walletTransactionPeerOnchainGift oWalletTransactionPeer action:oWalletOnchainGiftAction
4afe8f6d updates.differenceTooLong oupdates.Difference pts:i
4b09ebbc storage.fileMov ostorage.FileType
4b3e14d6 boost oBoost flags:# gift:1t giveaway:2t unclaimed:3t id:s user_id:0l giveaway_msg_id:2i date:i expires:i used_gift_slug:4s multiplier:5i stars:6l
4b425864 inputBotInlineMessageGame oInputBotInlineMessage flags:# reply_markup:2oReplyMarkup
4b7d786a pollAnswer oPollAnswer flags:# text:oTextWithEntities option:b media:0oMessageMedia added_by:1oPeer date:1i
4b9e22a0 reactionNotificationsFromAll oReactionNotificationsFrom
4ba3a95a messageReactor oMessageReactor flags:# top:0t my:1t anonymous:2t peer_id:3oPeer count:i
4bbb8f01 updateEditEphemeralMessage oUpdate message:oEphemeralMessage
4bc89693 wallet.tonConnectChallenge owallet.TonConnectChallenge challenge:b event_id:l
4bff8ea0 account.authorizations oaccount.Authorizations authorization_ttl_days:i authorizations:voAuthorization
]],
[19] = [[

4c1ef10e wallet.nftAttribute owallet.NftAttribute trait_type:s value:s
4c2a5d62 textSpoiler oRichText text:oRichText
4c3e069d account.autoSaveSettings oaccount.AutoSaveSettings users_settings:oAutoSaveSettings chats_settings:oAutoSaveSettings broadcasts_settings:oAutoSaveSettings exceptions:voAutoSaveException chats:voChat users:voUser
4c4537c8 messages.composedRichMessageWithAI omessages.ComposedRichMessageWithAI result:oRichMessage
4c4e743f messageEntityCashtag oMessageEntity offset:i length:i
4d22ff98 webViewResultUrl oWebViewResult flags:# fullsize:1t fullscreen:2t same_origin:3t query_id:0l url:s
4d4bd46a profileTabGifts oProfileTab
4d6deea5 updateShortChatMessage oUpdates flags:# out:1t mentioned:4t media_unread:5t silent:13t id:i from_id:l chat_id:l message:s pts:i pts_count:i date:i fwd_from:2oMessageFwdHeader via_bot_id:11l reply_to:3oMessageReplyHeader entities:7voMessageEntity ttl_period:25i
4d712f2e updateBotCommands oUpdate peer:oPeer bot_id:l commands:voBotCommand
4d818d5d inputInvoiceStarGiftUpgrade oInputInvoice flags:# keep_original_details:0t stargift:oInputSavedStarGift
4d8a0299 botInfo oBotInfo flags:# has_preview_medias:6t user_id:0l description:1s description_photo:4oPhoto description_document:5oDocument commands:2voBotCommand menu_button:3oBotMenuButton privacy_policy_url:7s app_settings:8oBotAppSettings verifier_settings:9oBotVerifierSettings
4dba4501 account.takeout oaccount.Takeout id:l
4dbe9226 inputPrivacyKeySavedMusic oInputPrivacyKey
4e4df4bb messageFwdHeader oMessageFwdHeader flags:# imported:7t saved_out:11t from_id:0oPeer from_name:5s date:i channel_post:2i post_author:3s saved_from_peer:4oPeer saved_from_msg_id:4i saved_from_id:8oPeer saved_from_name:9s saved_date:10i psa_type:6s
4e5f810d payments.paymentResult opayments.PaymentResult updates:oUpdates
4e7085ea starGiftAttributePattern oStarGiftAttribute name:s document:oDocument rarity:oStarGiftAttributeRarity
4e80a379 updateStarsBalance oUpdate balance:oStarsAmount
4e90bfd6 updateMessageID oUpdate id:i random_id:l
4f11bae1 userProfilePhotoEmpty oUserProfilePhoto
4f4456d3 pageBlockPullquote oPageBlock text:oRichText caption:oRichText
4f58a237 buttonTypeRequestPeer oButtonType flags:# button_id:i peer_type:oRequestPeerType max_quantity:i
4f96cb18 inputPrivacyKeyStatusTimestamp oInputPrivacyKey
4fa417f2 inputBotInlineResultGame oInputBotInlineResult id:s short_name:s send_message:oInputBotInlineMessage
4fc81d6e account.savedMusicIdsNotModified oaccount.SavedMusicIds
4fcba9c8 messages.archivedStickers omessages.ArchivedStickers count:i sets:voStickerSetCovered
4fdd3430 keyboardButtonStyle oKeyboardButtonStyle flags:# bg_primary:0t bg_danger:1t bg_success:2t icon:3l
]],
[20] = [[

500e6dfa privacyKeyChatInvite oPrivacyKey
502f92f7 messageActionInviteToGroupCall oMessageAction call:oInputGroupCall users:vl
504aa18f updateSentPhoneCode oUpdate sent_code:oauth.SentCode
5059dc73 feedPosition oFeedPosition date:i peer:oPeer id:i
5060a3f4 messageActionSetChatWallPaper oMessageAction flags:# same:0t for_both:1t wallpaper:oWallPaper
50a04e45 account.privacyRules oaccount.PrivacyRules rules:voPrivacyRule chats:voChat users:voUser
50a38e0e updateWalletTonConnectSession oUpdate session:oTonConnectSession
50ca4de1 phoneCallDiscarded oPhoneCall flags:# need_rating:2t need_debug:3t video:6t id:l reason:0oPhoneCallDiscardReason duration:1i
50cc03d3 webPageAttributeStickerSet oWebPageAttribute flags:# emojis:0t text_color:1t stickers:voDocument
50cd067c stats.storyStats ostats.StoryStats views_graph:oStatsGraph reactions_by_emotion_graph:oStatsGraph
50f5c392 inputMessagesFilterVoice oMessagesFilter
512fe446 payments.uniqueStarGiftValueInfo opayments.UniqueStarGiftValueInfo flags:# last_sale_on_fragment:1t value_is_average:6t currency:s value:l initial_sale_date:i initial_sale_stars:l initial_sale_price:l last_sale_date:0i last_sale_price:0l floor_price:2l average_price:3l listed_count:4i fragment_listed_count:5i fragment_listed_url:5s
514519e2 dialogPeerFolder oDialogPeer folder_id:i
519524ea textHashtag oRichText text:oRichText
51e6ee4f storyItemDeleted oStoryItem id:i
523da4eb reactionPaid oReaction
52564893 sendMessageRichMessageDraftAction oSendMessageAction flags:# can_stop:0t keep_on_stop:1t random_id:l rich_message:oRichMessage
527d22eb emailVerifyPurposeLoginChange oEmailVerifyPurpose
528a0677 storage.fileMp3 ostorage.FileType
52928bca chatReactionsAll oChatReactions flags:# allow_custom:0t
52d8ccd9 messageMediaDocument oMessageMedia flags:# nopremium:3t spoiler:4t video:6t round:7t voice:8t document:0oDocument alt_documents:5voDocument video_cover:9oPhoto video_timestamp:10i ttl_seconds:2i
5334759c help.premiumPromo ohelp.PremiumPromo status_text:s status_entities:voMessageEntity video_sections:vs videos:voDocument period_options:voPremiumSubscriptionOption users:voUser
5353e5a7 auth.sentCodeTypeCall oauth.SentCodeType length:i
535f779d statsGroupTopInviter oStatsGroupTopInviter user_id:l invitations:i
5366c915 phoneCallEmpty oPhoneCall id:l
5367e5be inputSecureFile oInputSecureFile id:l access_hash:l
53909779 channelAdminLogEventActionToggleSlowMode oChannelAdminLogEventAction prev_value:i new_value:i
53b22baf messages.searchResultsPositions omessages.SearchResultsPositions count:i positions:voSearchResultsPosition
53e6f1ec updateDeleteQuickReply oUpdate shortcut_id:i
53f3ce5a inputInlineButtonTypeUserProfile oInlineButtonType user_id:oInputUser
]],
[21] = [[

541a1d1a userStatusLastWeek oUserStatus flags:# by_me:0t
54236209 starsGiveawayWinnersOption oStarsGiveawayWinnersOption flags:# default:0t users:i per_user_stars:l
548a30f5 account.getPassword qoaccount.Password
54b56617 webPageAttributeTheme oWebPageAttribute flags:# documents:0voDocument settings:1oThemeSettings
54c01850 updateChatDefaultBannedRights oUpdate peer:oPeer default_banned_rights:oChatBannedRights version:i
54e70c31 walletTransactionPeerChannel oWalletTransactionPeer flags:# channel_id:l address:s domain:0s
55188a2e channelAdminLogEventActionChangeAbout oChannelAdminLogEventAction prev_value:s new_value:s
55b9ed3b walletStakingActionDeposit oWalletStakingAction
56022f4d updateLangPack oUpdate difference:oLangPackDifference
560f8935 messages.sentEncryptedMessage omessages.SentEncryptedMessage date:i
564edaeb stories.albumsNotModified ostories.Albums
564fe691 updateLoginToken oUpdate
565251e2 starGiftAttributeModel oStarGiftAttribute flags:# crafted:0t name:s document:oDocument rarity:oStarGiftAttributeRarity
566fe7cd updateDeleteQuickReplyMessages oUpdate shortcut_id:i messages:vi
56730bcc null oNull
56d6a247 channelAdminLogEventActionToggleGroupCallSetting oChannelAdminLogEventAction join_muted:B
56dbfcf8 updateDeleteEphemeralMessages oUpdate peer:oPeer ids:vi
56e0d474 messageMediaGeo oMessageMedia geo:oGeoPoint
56e9f0e4 inputMessagesFilterPhotoVideo oMessagesFilter
5719bacc inputPrivacyKeyProfilePhoto oInputPrivacyKey
571d2742 updateReadFeaturedStickers oUpdate
5725e40a cdnConfig oCdnConfig public_keys:voCdnPublicKey
574b617f inputPageBlockMap oPageBlock geo:oInputGeoPoint zoom:i w:i h:i caption:oPageCaption
5784d3e1 messages.getMessagesViews qomessages.MessageViews peer:oInputPeer id:vi increment:B
5787686d mediaAreaStarGift oMediaArea coordinates:oMediaAreaCoordinates slug:s
5796e780 channelAdminLogEventActionChangePeerColor oChannelAdminLogEventAction prev_value:oPeerColor new_value:oPeerColor
57adc690 phoneCallDiscardReasonHangup oPhoneCallDiscardReason
57de635e messageActionSuggestProfilePhoto oMessageAction photo:oPhoto
57df45a7 inputWalletCardSticker oInputWalletCardSticker coordinates:oMediaAreaCoordinates nft_address:s
57e28221 account.contentSettings oaccount.ContentSettings flags:# sensitive_enabled:0t sensitive_can_change:1t
57e2f66c inputMessagesFilterEmpty oMessagesFilter
]],
[22] = [[

5806b4ec channelAdminLogEventActionParticipantEditRank oChannelAdminLogEventAction user_id:l prev_rank:s new_rank:s
582464e3 tonConnectNextEventId oTonConnectNextEventId event_id:l
58707d28 channelAdminLogEventActionCreateTopic oChannelAdminLogEventAction topic:oForumTopic
5881323a inputReplyToStory oInputReplyTo peer:oInputPeer story_id:i
58943ee2 messages.setTyping qB flags:# peer:oInputPeer top_msg_id:0i action:oSendMessageAction
58dbcab8 inputReportReasonSpam oReportReason
59080c20 pageBlockMath oPageBlock source:s
59511722 peerUser oPeer user_id:l
59d78fc5 stories.storyViewsList ostories.StoryViewsList flags:# count:i views_count:i forwards_count:i reactions_count:i views:voStoryView chats:voChat users:voUser next_offset:0s
59e65335 messages.emojiGameUnavailable omessages.EmojiGameInfo
59ffdb31 ephemeral.welcomeMessagesNotModified oephemeral.WelcomeMessages
5a0a066d businessIntro oBusinessIntro flags:# title:s description:s sticker:0oDocument
5a17b5e5 inputEncryptedFile oInputEncryptedFile id:l access_hash:l
5a4fcce5 inputPrivacyValueAllowBots oInputPrivacyRule
5a50fca4 channelAdminLogEventActionExportedInviteDelete oChannelAdminLogEventAction invite:oExportedChatInvite
5a686d7c chatInviteAlready oChatInvite chat:oChat
5b11125a baseThemeArctic oBaseTheme
5b934f9d inputChannelFromMessage oInputChannel peer:oInputPeer msg_id:i channel_id:l
5bb98608 updatePinnedChannelMessages oUpdate flags:# pinned:0t channel_id:l messages:vi pts:i pts_count:i
]],
[23] = [[

5c467992 inputNotifyForumTopic oInputNotifyPeer peer:oInputPeer top_msg_id:i
5c9d3702 chatInvite oChatInvite flags:# channel:0t broadcast:1t public:2t megagroup:3t request_needed:6t verified:7t scam:8t fake:9t can_refulfill_subscription:11t title:s about:5s photo:oPhoto participants_count:i participants:4voUser color:i subscription_pricing:10oStarsSubscriptionPricing subscription_form_id:12l bot_verification:13oBotVerification
5cc761bd emojiKeywordsDifference oEmojiKeywordsDifference lang_code:s from_version:i version:i keywords:voEmojiKeyword
5cd3709d inlineButtonTypeGame oInlineButtonType
5ce14175 popularContact oPopularContact client_id:l importers:i
5d20bae8 messageActionChangeCommunity oMessageAction flags:# community_id:0l
5d75a138 updates.differenceEmpty oupdates.Difference date:i seq:i
5d8d353b channelAdminLogEventActionPinTopic oChannelAdminLogEventAction flags:# prev_topic:0oForumTopic new_topic:1oForumTopic
5da674b7 botAppNotModified oBotApp
5dab1af4 exportedMessageLink oExportedMessageLink link:s html:s
5dd69e12 contacts.getContacts qocontacts.Contacts hash:l
5e002502 auth.sentCode oauth.SentCode flags:# type:oauth.SentCodeType phone_code_hash:s next_type:1oauth.CodeType timeout:2i
5e0589f1 starsGiftOption oStarsGiftOption flags:# extended:1t stars:l store_product:0s currency:s amount:l
5e0fb7b9 messages.historyImportParsed omessages.HistoryImportParsed flags:# pm:0t group:1t title:2s
5e477b25 channelAdminLogEventActionChangeProfilePeerColor oChannelAdminLogEventAction prev_value:oPeerColor new_value:oPeerColor
5ec4be43 inlineQueryPeerTypeMegagroup oInlineQueryPeerType
5f206716 messages.messagesSlice omessages.Messages flags:# inexact:1t count:i next_rate:0i offset_id_offset:2i search_flood:3oSearchPostsFlood messages:voMessage topics:voForumTopic chats:voChat users:voUser
5f2d1df2 premiumSubscriptionOption oPremiumSubscriptionOption flags:# current:1t can_purchase_upgrade:2t transaction:3s months:i currency:s amount:l bot_url:s store_product:0s
5f3b8a00 requestPeerTypeUser oRequestPeerType flags:# bot:0B premium:1B
5f5c95f1 channelAdminLogEventActionTogglePreHistoryHidden oChannelAdminLogEventAction new_value:B
5f91eb5b messages.quickRepliesNotModified omessages.QuickReplies
5fb224d5 chatAdminRights oChatAdminRights flags:# change_info:0t post_messages:1t edit_messages:2t delete_messages:3t ban_users:4t invite_users:5t pin_messages:7t add_admins:9t anonymous:10t manage_call:11t other:12t manage_topics:13t post_stories:14t edit_stories:15t delete_stories:16t manage_direct_messages:17t manage_ranks:18t manage_linked_peers:19t manage_welcome_messages:20t
]],
[24] = [[

6010c534 messages.foundStickersNotModified omessages.FoundStickers flags:# next_offset:0i
60682812 starsTransactionPeerAds oStarsTransactionPeer
6090d6d5 storyReaction oStoryReaction peer_id:oPeer date:i reaction:oReaction
60a79c79 channelAdminLogEventActionToggleSignatureProfiles oChannelAdminLogEventAction new_value:B
60bccb0d walletOwnershipProof oWalletOwnershipProof timestamp:i signature:b
61695cb0 chatInvitePeek oChatInvite chat:oChat expires:i
616f7fe8 inputStorePaymentGiftPremium oInputStorePaymentPurpose user_id:oInputUser currency:s amount:l
61ca29d3 messages.chatInviteJoinResultWebView omessages.ChatInviteJoinResult bot_id:l query_id:l users:voUser
61f0d4c7 encryptedChat oEncryptedChat id:i access_hash:l date:i admin_id:l participant_id:l g_a_or_b:b key_fingerprint:l
623a8fa0 urlAuthResultAccepted oUrlAuthResult flags:# url:0s
628c9224 missingInvitee oMissingInvitee flags:# premium_would_allow_invite:0t premium_required_for_pm:1t user_id:l
628cbc6f sendMessageChooseContactAction oSendMessageAction
629f1980 auth.loginToken oauth.LoginToken expires:i token:b
629f66ce inputTonConnectOauthSession oInputTonConnectOauthSession session_id:l challenge_answer:b body:b proof:oWalletOwnershipProof
62ba04d9 updateNewChannelMessage oUpdate message:oMessage pts:i pts_count:i
62d706b8 users.users ousers.Users users:voUser
62dc8b48 inputFileStoryDocument oInputFile id:oInputDocument
6319d612 documentAttributeSticker oDocumentAttribute flags:# mask:1t alt:s stickerset:oInputStickerSet mask_coords:0oMaskCoords
6334ee9a inlineQueryPeerTypeBroadcast oInlineQueryPeerType
635b4c09 updateChannel oUpdate channel_id:l
635fe375 phoneConnectionWebrtc oPhoneConnection flags:# turn:0t stun:1t id:l ip:s ipv6:s port:i username:s password:s
63a440dc inputWalletNew oInputWalletReplacement
63c3dd0a stories.stories ostories.Stories flags:# count:i stories:voStoryItem pinned_to_top:0vi chats:voChat users:voUser
63c66506 messages.getMessages qomessages.Messages id:voInputMessage
63ca67aa pageListItemBlocks oPageListItem flags:# checkbox:0t checked:1t blocks:voPageBlock
63cacf26 account.autoDownloadSettings oaccount.AutoDownloadSettings low:oAutoDownloadSettings medium:oAutoDownloadSettings high:oAutoDownloadSettings
]],
[25] = [[

6410a5d2 stickerSetCovered oStickerSetCovered set:oStickerSet cover:oDocument
64199744 secureFileEmpty oSecureFile
64407ea7 monoForumDialog oSavedDialog flags:# unread_mark:3t nopaid_messages_exception:4t peer:oPeer top_message:i read_inbox_max_id:i read_outbox_max_id:i unread_count:i unread_reactions_count:i draft:1oDraftMessage
64600527 inputDialogPeerFolder oInputDialogPeer folder_id:i
64642db3 channelAdminLogEventActionParticipantSubExtend oChannelAdminLogEventAction prev_participant:oChannelParticipant new_participant:oChannelParticipant
64b334e1 shareThemeEmojiBackdrop oShareTheme flags:# backdrop_id:0i emojis:1voReaction
64bd0306 inputEncryptedFileUploaded oInputEncryptedFile id:l parts:i md5_checksum:s key_fingerprint:i
64e475c2 messageEntityEmail oMessageEntity offset:i length:i
64f36dfc channelAdminLogEventActionToggleAntiSpam oChannelAdminLogEventAction new_value:B
64ff9fd5 messages.chats omessages.Chats chats:voChat
652f4c71 feedItemMessageGroup oFeedItem messages:voMessage
65427b82 privacyValueAllowAll oPrivacyRule
65899777 userStatusLastMonth oUserStatus flags:# by_me:0t
6592a1a7 chatForbidden oChat id:l title:s
65a0fa4d pageBlockCollage oPageBlock items:voPageBlock caption:oPageCaption
65c8b78d walletOnchainGiftActionOfferCancel oWalletOnchainGiftAction flags:# offer_address:s counterparty_address:0s price:1l refund_amount:l fine:2l
65efe954 community oChat flags:# creator:0t left:2t min:12t flags2:# collapsed_in_dialogs:52t id:l access_hash:13l title:s photo:oChatPhoto date:i admin_rights:14oChatAdminRights default_banned_rights:18oChatBannedRights
65f00ce3 inputInvoiceStars oInputInvoice purpose:oInputStorePaymentPurpose
661d4037 chatReactionsSome oChatReactions reactions:voReaction
6628562c account.updateStatus qB offline:B
666220e9 secureValueErrorFiles oSecureValueError type:oSecureValueType file_hash:vb text:s
66a66a3b inputWalletImported oInputWalletReplacement flags:# public_key:b anchor_public_key:0b proof:oWalletOwnershipProof
66afa166 help.deepLinkInfoEmpty ohelp.DeepLinkInfo
66b25953 encryptedChatWaiting oEncryptedChat id:i access_hash:l date:i admin_id:l participant_id:l
66d1670b pageBlockBlockquote oPageBlock flags:# collapsed:0t text:oRichText caption:oRichText
6724abc4 textBold oRichText text:oRichText
67753ac8 groupCallParticipantVideo oGroupCallParticipantVideo flags:# paused:0t endpoint:s source_groups:voGroupCallParticipantVideoSourceGroup audio_source:1i
67e731ad pageBlockHeading3 oPageBlock text:oRichText
]],
[26] = [[

682a41a9 pageBlockHeading6 oPageBlock text:oRichText
683b2c52 updatePinnedForumTopic oUpdate flags:# pinned:0t peer:oPeer topic_id:i
686c85a6 updatePinnedSavedDialogs oUpdate flags:# order:0voDialogPeer
6880b94d messages.peerSettings omessages.PeerSettings settings:oPeerSettings chats:voChat users:voUser
688a30aa updateNewStickerSet oUpdate stickerset:omessages.StickerSet
68cb6283 messageMediaStory oMessageMedia flags:# via_mention:1t peer:oPeer id:i story:0oStoryItem
691e9052 updateInlineBotCallbackQuery oUpdate flags:# query_id:l user_id:l msg_id:oInputBotInlineMessageID chat_instance:l data:0b game_short_name:1s
69279795 inputSavedStarGiftUser oInputSavedStarGift msg_id:i
692a5488 pageButton oPageButton flags:# text:oRichText type:oInlineButtonType style:0oRichButtonStyle
695c9e7c updateReadChannelDiscussionOutbox oUpdate channel_id:l top_msg_id:i read_max_id:i
695dd042 exportedNoPaidMessagesToken oExportedNoPaidMessagesToken flags:# token:s url:s expires:0i
69b8c4bf messageActionWalletTonConnectRequest oMessageAction flags:# accepted:2t declined:3t session_id:l expires:i topic:0s trace_id:1s dapp_name:4s
69d66c45 inputReplyToMonoForum oInputReplyTo monoforum_peer_id:oInputPeer
69ec56a3 privacyKeyForwards oPrivacyKey
69ef72c4 inputDialogPeerCommunity oInputDialogPeer community:oInputChannel
69f916f8 messageActionSuggestedPostRefund oMessageAction flags:# payer_initiated:0t
6a1dc4be inputPhoneContact oInputContact flags:# client_id:l phone:s first_name:s last_name:s note:0oTextWithEntities
6a4afc38 channelAdminLogEventActionChangeUsername oChannelAdminLogEventAction prev_value:s new_value:s
6a4ee832 help.deepLinkInfo ohelp.DeepLinkInfo flags:# update_app:0t message:s entities:1voMessageEntity
6a7e7366 updatePeerSettings oUpdate peer:oPeer settings:oPeerSettings
6ac3f2aa updateWalletState oUpdate state:oWalletState
6b134e8e privacyValueAllowChatParticipants oPrivacyRule chats:vl
6b39f4ec payments.starGiftAuctionState opayments.StarGiftAuctionState gift:oStarGift state:oStarGiftAuctionState user_state:oStarGiftAuctionUserState timeout:i users:voUser chats:voChat
6be7187b feedItemInterestCategories oFeedItem
]],
[27] = [[

6c0d8e23 updateBotStarsSubscription oUpdate flags:# canceled:0t payment_failed:1t restored:2t user_id:l payload:b qts:i
6c207376 payments.starsRevenueStats opayments.StarsRevenueStats flags:# top_hours_graph:0oStatsGraph revenue_graph:oStatsGraph status:oStarsRevenueStatus usd_rate:d
6c24f3dd topPeerCategoryBotsGuestChat oTopPeerCategory
6c37c15c documentAttributeImageSize oDocumentAttribute w:i h:i
6c3f19b9 textFixed oRichText text:oRichText
6c4666e3 feed.interestCategory ofeed.InterestCategory flags:# id:i title:s emoji:0s emoji_document_id:1l
6c47ac9f langPackStringPluralized oLangPackString flags:# key:s zero_value:0s one_value:1s two_value:2s few_value:3s many_value:4s other_value:s
6c8e1e06 birthday oBirthday flags:# day:i month:i year:0i
6c9ce8ed payments.starsStatus opayments.StarsStatus flags:# balance:oStarsAmount subscriptions:1voStarsSubscription subscriptions_next_offset:2s subscriptions_missing_balance:4l history:3voStarsTransaction next_offset:0s chats:voChat users:voUser
6c9d0efe aicompose.tones oaicompose.Tones hash:l tones:voAiComposeTone users:voUser
6cef8ac7 messageEntityBotCommand oMessageEntity offset:i length:i
6d5f77ee baseThemeTinted oBaseTheme
6d640318 pageBlockButtonRow oPageBlock flags:# align_left:0t align_center:1t align_right:2t buttons:voPageButton
6e153f16 messages.stickerSet omessages.StickerSet set:oStickerSet packs:voStickerPack keywords:voStickerKeyword documents:voDocument
6e6fe51c updateDialogPinned oUpdate flags:# pinned:0t folder_id:1i peer:oDialogPeer
6e941a38 channelAdminLogEventActionChangeHistoryTTL oChannelAdminLogEventAction prev_value:i new_value:i
6ebdff91 fragment.collectibleInfo ofragment.CollectibleInfo purchase_date:i currency:s amount:l crypto_currency:s crypto_amount:l url:s
6ed02538 messageEntityUrl oMessageEntity offset:i length:i
6efc5e81 stories.allStories ostories.AllStories flags:# has_more:0t count:i state:s peer_stories:voPeerStories chats:voChat users:voUser stealth_mode:oStoriesStealthMode
6f09ac31 reportResultAddComment oReportResult flags:# optional:0t option:b
6f0c34df notificationSoundNone oNotificationSound
6f635b0d messageEntityHashtag oMessageEntity offset:i length:i
6f747657 pageCaption oPageCaption text:oRichText credit:oRichText
6f7863f4 updateRecentReactions oUpdate
6f89170e inputFeedEvent oInputFeedEvent peer:oInputPeer msg_id:i action:s surface:s flags:# recommendation_id:0l recommendation_rank:1i recommendation_role:2s kind:3s duration_ms:4i event_time:5i random_id:6l
6f8b32aa inputBusinessRecipients oInputBusinessRecipients flags:# existing_chats:0t new_chats:1t contacts:2t non_contacts:3t exclude_selected:5t users:4voInputUser
6fb4ad87 messages.emojiGroupsNotModified omessages.EmojiGroups
6fe1a881 botCommandScopeChats oBotCommandScope
]],
[28] = [[

70322949 messageMediaContact oMessageMedia phone_number:s first_name:s last_name:s vcard:s user_id:l
7063c3db updatePendingJoinRequests oUpdate peer:oPeer requests_pending:i recent_requesters:vl
706702fb communityFull oChatFull flags:# id:l about:s chat_photo:oPhoto linked_peers:voCommunityPeer notify_settings:3oPeerNotifySettings admins_count:1i kicked_count:2i peer_link_requests_pending:0i
7084a7be updateContactsReset oUpdate
709b2405 channelAdminLogEventActionEditMessage oChannelAdminLogEventAction prev_message:oMessage new_message:oMessage
70abc3fd pageBlockTitle oPageBlock text:oRichText
70b772a8 contacts.topPeers ocontacts.TopPeers categories:voTopPeerCategoryPeers chats:voChat users:voUser
70c4fe03 payments.paymentReceipt opayments.PaymentReceipt flags:# date:i bot_id:l provider_id:l title:s description:s photo:2oWebDocument invoice:oInvoice info:0oPaymentRequestedInfo shipping:1oShippingOption tip_amount:3l currency:s total_amount:l credentials_title:s users:voUser
711d692d recentStory oRecentStory flags:# live:0t max_id:1i
712e27fd storiesStealthMode oStoriesStealthMode flags:# active_until_date:0i cooldown_until_date:1i
71777116 messageEntityDiffInsert oMessageEntity offset:i length:i
7184603b emojiStatusCollectible oEmojiStatus flags:# collectible_id:l document_id:l title:s slug:s pattern_document_id:l center_color:i edge_color:i pattern_color:i text_color:i until:0i
71bd134c dialogFolder oDialog flags:# pinned:2t folder:oFolder peer:oPeer top_message:i unread_muted_peers_count:i unread_unmuted_peers_count:i unread_muted_messages_count:i unread_unmuted_messages_count:i
71e4ea58 reactionsNotifySettings oReactionsNotifySettings flags:# messages_notify_from:0oReactionNotificationsFrom stories_notify_from:1oReactionNotificationsFrom poll_votes_notify_from:2oReactionNotificationsFrom sound:oNotificationSound show_previews:B
71f276c4 disallowedGiftsSettings oDisallowedGiftsSettings flags:# disallow_unlimited_stargifts:0t disallow_limited_stargifts:1t disallow_unique_stargifts:2t disallow_premium_gifts:3t disallow_stargifts_from_channels:4t
72091c80 inputWallPaperSlug oInputWallPaper slug:s
721251fe feedSettings oFeedSettings flags:# exclude_archive:0t open_added:1t expanded_view:4t filter_ids:vi for_you_translate_to_lang:2s for_you_do_not_translate_langs:3vs
725afbbc contacts.resolveUsername qocontacts.ResolvedPeer flags:# username:s referer:0s
725b04c3 updatesCombined oUpdates updates:voUpdate users:voUser chats:voChat date:i seq_start:i seq:i
725bb4eb payments.starGiftDepositPayload opayments.StarGiftDepositPayload nft_address:s payload:b amount:l
728bed5a walletTransactionPeerUnsupported oWalletTransactionPeer
72a3158c auth.codeTypeSms oauth.CodeType
72c64955 profileTabMedia oProfileTab
72f0eaae inputDocumentEmpty oInputDocument
7307544f requestedPeerChat oRequestedPeer flags:# chat_id:l title:0s photo:2oPhoto
7311ca11 webPageNotModified oWebPage flags:# cached_page_views:0i
734c2e7b updateTranscribedAudioFile oUpdate flags:# pending:0t transcription_id:l text:s
73924be0 messageEntityPre oMessageEntity offset:i length:i language:s
73a379eb highScore oHighScore pos:i user_id:l score:i
73ada76b messageActionStarGiftPurchaseOfferDeclined oMessageAction flags:# expired:0t gift:oStarGift price:oStarsAmount
]],
[29] = [[

741cd3e3 auth.codeTypeCall oauth.CodeType
744694e0 textPlain oRichText text:s
74535f21 messages.messagesNotModified omessages.Messages count:i
74585fb1 updateReadFeed oUpdate flags:# filter_id:i max_position:oFeedPosition unread_count:0i unread_muted_count:0i
74ae4240 updates oUpdates updates:voUpdate users:voUser chats:voChat date:i seq:i
74aee3e0 starsTonAmount oStarsAmount amount:l
74cda504 messagePeerVoteInputOption oMessagePeerVote peer:oPeer date:i
74d8be99 updateSavedRingtones oUpdate
751f08fa inputStorePaymentStarsGiveaway oInputStorePaymentPurpose flags:# only_new_subscribers:0t winners_are_visible:3t stars:l boost_peer:oInputPeer additional_peers:1voInputPeer countries_iso2:2vs prize_description:4s random_id:l until_date:i currency:s amount:l users:i
751f3146 textWithEntities oTextWithEntities text:s entities:voMessageEntity
7533a588 botMenuButtonDefault oBotMenuButton
75588b3f inputClientProxy oInputClientProxy address:s port:i
75b3b798 updateStory oUpdate peer:oPeer story:oStoryItem
75c1ad70 inputReplyToMessage oInputReplyTo flags:# reply_to_msg_id:i top_msg_id:0i reply_to_peer_id:1oInputPeer quote_text:2s quote_entities:3voMessageEntity quote_offset:4i monoforum_peer_id:5oInputPeer todo_item_id:6i poll_option:7b quote_rich:8voRichText
75c78e60 photoSize oPhotoSize type:s w:i h:i size:i
7600b9d3 message oMessage flags:# out:1t mentioned:4t media_unread:5t silent:13t post:14t from_scheduled:18t legacy:19t edit_hide:21t pinned:24t noforwards:26t invert_media:27t flags2:# offline:33t video_processing_pending:36t paid_suggested_post_stars:40t paid_suggested_post_ton:41t id:i from_id:8oPeer from_boosts_applied:29i from_rank:44s peer_id:oPeer saved_peer_id:28oPeer fwd_from:2oMessageFwdHeader via_bot_id:11l via_business_bot_id:32l guestchat_via_from:51oPeer reply_to:3oMessageReplyHeader date:i message:s media:9oMessageMedia reply_markup:6oReplyMarkup entities:7voMessageEntity views:10i forwards:10i replies:23oMessageReplies edit_date:15i post_author:16s grouped_id:17l reactions:20oMessageReactions restriction_reason:22voRestrictionReason ttl_period:25i quick_reply_shortcut_id:30i effect:34l factcheck:35oFactCheck report_delivery_until_date:37i paid_message_stars:38l suggested_post:39oSuggestedPost schedule_repeat_period:42i summary_from_language:43s rich_message:45oRichMessage
76141ebd communityPeer oCommunityPeer flags:# can_view_history:2t visible:0B peer:oPeer
761e6af4 messageEntityBankCard oMessageEntity offset:i length:i
764cf810 botInlineMessageMediaAuto oBotInlineMessage flags:# invert_media:3t message:s entities:1voMessageEntity reply_markup:2oReplyMarkup
76768bed pageBlockDetails oPageBlock flags:# open:0t blocks:voPageBlock title:oRichText
767d61eb help.peerColorProfileSet ohelp.PeerColorSet palette_colors:vi bg_colors:vi story_colors:vi
768e3aad messages.availableReactions omessages.AvailableReactions hash:i reactions:voAvailableReaction
7699f014 updateMessagePollVote oUpdate poll_id:l peer:oPeer options:vb positions:vi qts:i
76a6d327 messageEntityTextUrl oMessageEntity offset:i length:i url:s
770416af mediaAreaChannelPost oMediaArea coordinates:oMediaAreaCoordinates channel_id:l msg_id:i
771a4e66 starGiftAuctionState oStarGiftAuctionState version:i start_date:i end_date:i min_bid_amount:l bid_levels:voAuctionBidLevel top_bidders:vl next_round_at:i last_gift_num:i gifts_left:i current_round:i total_rounds:i rounds:voStarGiftAuctionRound
773f4e66 messageMediaPoll oMessageMedia flags:# poll:oPoll results:oPollResults attached_media:0oMessageMedia
774278d4 messageActionStarGiftPurchaseOffer oMessageAction flags:# accepted:0t declined:1t gift:oStarGift price:oStarsAmount expires_at:i
77608b83 keyboardButtonRow oKeyboardButtonRow buttons:voKeyboardButton
77744d4a dialogFilterSuggested oDialogFilterSuggested filter:oDialogFilter description:s
7780bcb4 groupCallDiscarded oGroupCall id:l access_hash:l duration:i
7781fe18 webPageAttributeAiComposeTone oWebPageAttribute emoji_id:l
779600f9 inputMediaDocumentExternal oInputMedia flags:# spoiler:1t url:s ttl_seconds:0i video_cover:2oInputPhoto video_timestamp:3i
77b0e372 updateReadMonoForumInbox oUpdate channel_id:l saved_peer_id:oPeer read_max_id:i
77b15d1c stickerSetNoCovered oStickerSetCovered set:oStickerSet
77cdc9f1 inputPrivacyValueAllowPremium oInputPrivacyRule
77d01c3b contacts.importedContacts ocontacts.ImportedContacts imported:voImportedContact popular_invites:voPopularContact retry_contacts:vl users:voUser
77f36bf3 walletStakingInfo owallet.StakingInfo flags:# halted:0t deposits_closed:1t apr:d staked:l available:l pending_ton:l round_closes_at:i
]],
[30] = [[

780a0310 help.termsOfService ohelp.TermsOfService flags:# popup:0t id:oDataJSON text:s entities:voMessageEntity min_age_confirm:1i
78d4dec1 updateShort oUpdates update:oUpdate date:i
78fbf3a8 starGiftAttributeRarityEpic oStarGiftAttributeRarity
7903e3d9 messageReportOption oMessageReportOption text:s option:b
794d486f wallet.nftItems owallet.NftItems flags:# items:vowallet.NftItem next_offset:0s
79cf2195 feed.interestCategoriesNotModified ofeed.InterestCategories
79eb8cb3 account.webBrowserSettings oaccount.WebBrowserSettings flags:# open_external_browser:0t display_close_button:1t external_exceptions:voWebDomainException inapp_exceptions:voWebDomainException hash:l
79f5d419 reactionEmpty oReaction
7a0a14f5 account.simBindChallenge oaccount.SimBindChallenge token:s expires:i numbers:vs
7a0d7f42 messageActionGroupCall oMessageAction flags:# call:oInputGroupCall duration:0i
7a1e11d1 emojiList oEmojiList hash:l document_id:vl
7a3f6dff shareThemeBackdropsNotModified oShareThemeBackdrops
7a700873 secureValueErrorFile oSecureValueError type:oSecureValueType file_hash:b text:s
7a7c17a4 inputMessagesFilterRoundVoice oMessagesFilter
7a800e0a messageService oMessage flags:# out:1t mentioned:4t media_unread:5t reactions_are_possible:9t silent:13t post:14t legacy:19t id:i from_id:8oPeer peer_id:oPeer saved_peer_id:28oPeer reply_to:3oMessageReplyHeader date:i action:oMessageAction reactions:20oMessageReactions ttl_period:25i
7a8011e9 onrampQuote oOnrampQuote base_currency:s base_amount:s crypto_currency:s crypto_amount:s crypto_price:s fee_amount:s extra_fee_amount:s network_fee_amount:s total_amount:s payment_method:s expires_date:i
7a9abda9 emojiGroup oEmojiGroup title:s icon_emoji_id:l emoticons:vs
7ab58308 inputStarGiftAuctionSlug oInputStarGiftAuction slug:s
7ad15240 channel oChat flags:# creator:0t left:2t broadcast:5t verified:7t megagroup:8t restricted:9t signatures:11t min:12t scam:19t has_link:20t has_geo:21t slowmode_enabled:22t call_active:23t call_not_empty:24t fake:25t gigagroup:26t noforwards:27t join_to_send:28t join_request:29t forum:30t flags2:# stories_hidden:33t stories_hidden_min:34t stories_unavailable:35t signature_profiles:44t autotranslation:47t broadcast_messages_allowed:48t monoforum:49t forum_tabs:51t in_news:53t forum_sidebar:55t id:l access_hash:13l title:s username:6s photo:oChatPhoto date:i restriction_reason:9voRestrictionReason admin_rights:14oChatAdminRights banned_rights:15oChatBannedRights default_banned_rights:18oChatBannedRights participants_count:17i usernames:32voUsername stories_max_id:36oRecentStory color:39oPeerColor profile_color:40oPeerColor emoji_status:41oEmojiStatus level:42i subscription_until_date:43i bot_verification_icon:45l send_paid_messages_stars:46l linked_monoforum_id:50l linked_community_id:52l pinned_msg_id:54i
7b197dc8 userStatusRecently oUserStatus flags:# by_me:0t
7b560a0b starsTransactionPeerPlayMarket oStarsTransactionPeer
7b74ed71 help.timezonesList ohelp.TimezonesList timezones:voTimezone hash:i
7b9e1801 textCashtag oRichText text:oRichText
7be2677e onrampLimits oOnrampLimits base_currency:s base_min_amount:s base_max_amount:s crypto_min_amount:s crypto_max_amount:s payment_method:s
7beafa85 communityPeerRequest oCommunityPeerRequest flags:# visible:0t peer:oPeer requested_by:l date:i
7bf6b15c payments.paymentFormStars opayments.PaymentForm flags:# form_id:l bot_id:l title:s description:s photo:5oWebDocument invoice:oInvoice users:voUser
7bfbdefc attachMenuPeerTypeBroadcast oAttachMenuPeerType
]],
[31] = [[

7c1079d6 updateEphemeralBotCallbackQuery oUpdate flags:# query_id:l user_id:l peer:0oPeer msg_id:i data:b chat_instance:1l message:oEphemeralMessage
7c1a8022 botProfileWidget oBotProfileWidget flags:# can_query:0t background_query:1t payload:b public_data:2s public_data_hash:2l chat_data:3s
7c855cb5 inputMediaWidgetId oInputMedia flags:# widget_id:l chat_data:0s
7c8fe7b6 pageBlockVideo oPageBlock flags:# autoplay:0t loop:1t spoiler:2t video_id:l caption:oPageCaption
7cb34d79 updateBotChatInviteRequester oUpdate flags:# peer:oPeer date:i user_id:l about:s invite:oExportedChatInvite qts:i query_id:0l
7cde641d help.appConfigNotModified ohelp.AppConfig
7d09c27e secureFile oSecureFile id:l access_hash:l size:l dc_id:i date:i file_hash:b secret:b
7d5bd1f0 payments.starGiftAuctionAcquiredGifts opayments.StarGiftAuctionAcquiredGifts gifts:voStarGiftAuctionAcquiredGift users:voUser chats:voChat
7d6099dd securePlainPhone oSecurePlainData phone:s
7d627683 updateSentStoryReaction oUpdate peer:oPeer story_id:i reaction:oReaction
7d6be90e attachMenuPeerTypeSameBotPM oAttachMenuPeerType
7d748d04 dataJSON oDataJSON data:s
7d8375da inputMediaUploadedPhoto oInputMedia flags:# spoiler:2t live_photo:3t file:oInputFile stickers:0voInputDocument ttl_seconds:1i video:3oInputDocument
7da07ec9 inputPeerSelf oInputPeer
7dbf8673 sponsoredMessage oSponsoredMessage flags:# recommended:5t can_report:12t random_id:b url:s title:s message:s entities:1voMessageEntity photo:6oPhoto media:14oMessageMedia color:13oPeerColor button_text:s sponsor_info:7s additional_info:8s min_display_duration:15i max_display_duration:15i
7e1c1187 messageActionStarGiftUnique oMessageAction flags:# upgrade:0t transferred:1t saved:2t refunded:5t prepaid_upgrade:11t assigned:13t from_offer:14t craft:16t name_hidden:17t gift:oStarGift can_export_at:3i transfer_stars:4l from_id:6oPeer peer:7oPeer saved_id:7l resale_amount:8oStarsAmount can_transfer_at:9i can_resell_at:10i drop_original_details_stars:12l can_craft_at:15i message:18oTextWithEntities
7e6260d7 textConcat oRichText texts:voRichText
7e73b3a5 feedItemMessage oFeedItem message:oMessage
7ef0dd87 inputMessagesFilterUrl oMessagesFilter
7f077ad9 contacts.resolvedPeer ocontacts.ResolvedPeer peer:oPeer chats:voChat users:voUser
7f3b18ea inputPeerEmpty oInputPeer
7f5defa6 messages.invitedUsers omessages.InvitedUsers updates:oUpdates missing_invitees:voMissingInvitee
7f648b67 searchResultPosition oSearchResultsPosition msg_id:i date:i offset:i
7f891213 updateWebPage oUpdate webpage:oWebPage pts:i pts_count:i
7fcb13a8 messageActionChatEditPhoto oMessageAction photo:oPhoto
7fe91c14 stats.messageStats ostats.MessageStats views_graph:oStatsGraph reactions_by_emotion_graph:oStatsGraph
]],
[32] = [[

804361ea pageBlockAudio oPageBlock audio_id:l caption:oPageCaption
809ad9a6 botInlineMessageMediaWebPage oBotInlineMessage flags:# invert_media:3t force_large_media:4t force_small_media:5t manual:7t safe:8t message:s entities:1voMessageEntity url:s reply_markup:2oReplyMarkup
80c99768 inputMessagesFilterPhoneCalls oMessagesFilter flags:# missed:0t
80d26cc7 emojiGroupGreeting oEmojiGroup title:s icon_emoji_id:l emoticons:vs
80e11a7f messageActionPhoneCall oMessageAction flags:# video:2t call_id:l reason:0oPhoneCallDiscardReason duration:1i
80eb48af groupCallStreamChannel oGroupCallStreamChannel channel:i scale:i last_timestamp_ms:l
811f854f account.sentEmailCode oaccount.SentEmailCode email_pattern:s length:i
81602d47 autoSaveException oAutoSaveException peer:oPeer settings:oAutoSaveSettings
81b6b00a messages.chatInviteImporters omessages.ChatInviteImporters count:i importers:voChatInviteImporter users:voUser
82006484 auth.sentCodeTypeMissedCall oauth.SentCodeType prefix:s length:i
8216fba3 updateTheme oUpdate theme:oTheme
8235057e messages.clickSponsoredMessage qB flags:# media:0t fullscreen:1t random_id:b
826f8b60 messageEntityItalic oMessageEntity offset:i length:i
829d99da secureRequiredType oSecureRequiredType flags:# native_names:0t selfie_required:1t translation_required:2t type:oSecureValueType
82c9e290 messages.foundStickers omessages.FoundStickers flags:# next_offset:0i hash:l stickers:voDocument
82d1f706 userProfilePhoto oUserProfilePhoto flags:# has_video:0t personal:2t photo_id:l stripped_thumb:1b dc_id:i
82f9c2b7 payments.starGiftOnchainFixedSalePayload opayments.StarGiftOnchainSalePayload flags:# sale_address:s messages:vopayments.StarGiftOnchainOfferTxMessage gasless_messages:0vopayments.StarGiftOnchainOfferTxMessage
830b9ae4 notificationSoundLocal oNotificationSound title:s data:s
8317c0c3 updateBotWebhookJSON oUpdate data:oDataJSON
832175e0 inputBusinessAwayMessage oInputBusinessAwayMessage flags:# offline_only:0t shortcut_id:i schedule:oBusinessAwayMessageSchedule recipients:oInputBusinessRecipients
83268483 inputChatThemeEmpty oInputChatTheme
83281dbd inputRichFileDocument oInputRichFile id:s document:oInputDocument
833c0fac inlineQueryPeerTypePM oInlineQueryPeerType
83487af0 updateChatUserTyping oUpdate chat_id:l from_id:oPeer action:oSendMessageAction
83d60fc2 messageReplies oMessageReplies flags:# comments:0t replies:i replies_pts:i recent_repliers:1voPeer channel_id:0l max_id:2i read_max_id:3i
]],
[33] = [[

840649cf inputPrivacyValueAllowChatParticipants oInputPrivacyRule chats:vl
846f9e42 channels.sponsoredMessageReportResultChooseOption ochannels.SponsoredMessageReportResult title:s options:voSponsoredMessageReportOption
84a02a0d messages.savedGifs omessages.SavedGifs hash:l gifs:voDocument
84aa3a9c payments.starGiftWithdrawalUrl opayments.StarGiftWithdrawalUrl url:s
84b88578 messageActionPaidMessagesPrice oMessageAction flags:# broadcast_messages_allowed:0t stars:l
84d19185 messages.affectedMessages omessages.AffectedMessages pts:i pts_count:i
85c0f124 wallet.tonConnectPending owallet.TonConnectPending session:oTonConnectSession requests:voTonConnectRequest
85dd99d1 replyKeyboardMarkup oReplyMarkup flags:# resize:0t single_use:1t selective:2t persistent:4t force_reply:5t rows:voKeyboardButtonRow placeholder:3s
85e42301 phoneCallDiscardReasonMissed oPhoneCallDiscardReason
85fea03f stickers.suggestedShortName ostickers.SuggestedShortName short_name:s
86083459 inputFeedPost oInputFeedPost peer:oInputPeer msg_id:i
861cc8a0 inputStickerSetShortName oInputStickerSet short_name:s
86471d92 securePasswordKdfAlgoSHA512 oSecurePasswordKdfAlgo salt:b
86872538 inputMessagePinned oInputMessage
868a2aa5 secureValueErrorReverseSide oSecureValueError type:oSecureValueType file_hash:b text:s
869d758f secureValueError oSecureValueError type:oSecureValueType hash:b text:s
86b40b08 replyKeyboardForceReply oReplyMarkup flags:# single_use:1t selective:2t placeholder:3s
86f8613c premium.boostsList opremium.BoostsList flags:# count:i boosts:voBoost next_offset:0s users:voUser
86fccf85 updateMoveStickerSetToTop oUpdate flags:# masks:0t emojis:1t stickerset:l
871fb939 updateGeoLiveViewed oUpdate peer:oPeer msg_id:i
87214192 starGiftUnique oStarGift flags:# require_premium:6t resale_ton_only:7t theme_available:9t burned:14t crafted:15t onchain_sale:17t fixed_sale:19t my_sale:21t offer_min_amount:18l fee_bps:20i id:l gift_id:l title:s slug:s num:i owner_id:0oPeer owner_name:1s owner_address:2s attributes:voStarGiftAttribute availability_issued:i availability_total:i gift_address:3s resell_amount:4voStarsAmount released_by:5oPeer value_amount:8l value_currency:8s value_usd_amount:8l theme_peer:10oPeer peer_color:11oPeerColor host_id:12oPeer offer_min_stars:13i craft_chance_permille:16i
8763d3e1 chatParticipantsForbidden oChatParticipants flags:# chat_id:l self_participant:0oChatParticipant
87d0759e help.countriesList ohelp.CountriesList countries:vohelp.Country hash:i
87e2f155 messageActionGiveawayResults oMessageAction flags:# stars:0t winners_count:i unclaimed_count:i
87e5dfe4 inputChatThemeUniqueGift oInputChatTheme slug:s
]],
[34] = [[

881fb94b messages.emojiGroups omessages.EmojiGroups hash:i groups:voEmojiGroup
883a4108 inputMediaPoll oInputMedia flags:# poll:oPoll correct_answers:0vi attached_media:3oInputMedia solution:1s solution_entities:1voMessageEntity solution_media:2oInputMedia
889b59ef messages.savedReactionTagsNotModified omessages.SavedReactionTags
889c8615 payments.starGiftOnchainOfferTxMessage opayments.StarGiftOnchainOfferTxMessage flags:# destination:s value:l mode:i body:b init_state:0opayments.StarGiftOnchainOfferTxInitState
88bf9319 inputBotInlineResult oInputBotInlineResult flags:# id:s type:s title:1s description:2s url:3s thumb:4oInputWebDocument content:5oInputWebDocument send_message:oInputBotInlineMessage
88d37c56 messages.recentStickers omessages.RecentStickers hash:l packs:voStickerPack stickers:voDocument dates:vi
88f27fbc sendMessageRecordRoundAction oSendMessageAction
88f8f21b paymentFormMethod oPaymentFormMethod url:s title:s
890c3d89 inputBotInlineMessageID oInputBotInlineMessageID dc_id:i id:l access_hash:l
89137c0d secureValueTypeBankStatement oSecureValueType
8935fc73 reactionCustomEmoji oReaction document_id:l
8951abef updateNewAuthorization oUpdate flags:# unconfirmed:0t hash:l date:0i device:0s location:0s
8953ad37 inputChatPhoto oInputChatPhoto id:oInputPhoto
89fdd778 inputMediaStory oInputMedia peer:oInputPeer id:i
8a2932f3 payments.starGiftCollections opayments.StarGiftCollections collections:voStarGiftCollection
8a480e27 postInteractionCountersStory oPostInteractionCounters story_id:i views:i forwards:i reactions:i
8a53b014 messageMediaToDo oMessageMedia flags:# todo:oTodoList completions:0voTodoCompletion
8a86659c botInlineMessageMediaVenue oBotInlineMessage flags:# geo:oGeoPoint title:s address:s provider:s venue_id:s venue_type:s reply_markup:2oReplyMarkup
8ac32801 inputPaymentCredentialsGooglePay oInputPaymentCredentials payment_token:oDataJSON
8ae5c97a updateBotBusinessConnect oUpdate connection:oBotBusinessConnection qts:i
8aeabec3 secureData oSecureData data:b data_hash:b secret:b
8af09dd2 messages.foundStickerSets omessages.FoundStickerSets hash:l sets:voStickerSetCovered
8b725fce updatePaidReactionPrivacy oUpdate private:oPaidReactionPrivacy
8b73e763 privacyValueDisallowAll oPrivacyRule
8b883488 secureValueTypeRentalAgreement oSecureValueType
8ba403e4 requestedPeerChannel oRequestedPeer flags:# channel_id:l title:0s username:1s photo:2oPhoto
]],
[35] = [[

8c05f1c9 help.supportName ohelp.SupportName name:s
8c0f91fb updateAiComposeTones oUpdate
8c10603f inputGroupCallInviteMessage oInputGroupCall msg_id:i
8c5adfd9 chatInviteImporter oChatInviteImporter flags:# requested:0t via_chatlist:3t user_id:l date:i about:2s approved_by:1l
8c79b63c messagePeerReaction oMessagePeerReaction flags:# big:0t unread:1t my:2t peer_id:oPeer date:i reaction:oReaction
8c7f65e2 botInlineMessageText oBotInlineMessage flags:# no_webpage:0t invert_media:3t message:s entities:1voMessageEntity reply_markup:2oReplyMarkup
8c88c923 updateChannelUserTyping oUpdate flags:# channel_id:l top_msg_id:0i from_id:oPeer action:oSendMessageAction
8c92b098 businessWorkHours oBusinessWorkHours flags:# open_now:0t timezone_id:s weekly_open:voBusinessWeeklyOpen
8c9a88ac messages.webPagePreview omessages.WebPagePreview media:oMessageMedia chats:voChat users:voUser
8caa9a96 updateBotPrecheckoutQuery oUpdate flags:# query_id:l user_id:l payload:b info:0oPaymentRequestedInfo shipping_option_id:1s currency:s total_amount:l
8d52a951 auth.signIn qoauth.Authorization flags:# phone_number:s phone_code_hash:s phone_code:0s email_verification:1oEmailVerification
8d595cd6 storyViews oStoryViews flags:# has_viewers:1t views_count:i forwards_count:2i reactions:3voReactionCount reactions_count:4i recent_viewers:0vl
8d78512a communities.participantJoinedChats ocommunities.ParticipantJoinedChats creator_chat_ids:vl joined_chat_ids:vl chats:voChat users:voUser
8db33c4b reportResultReported oReportResult
8dca6aa5 photos.photos ophotos.Photos photos:voPhoto users:voUser
8e1a1775 nearestDc oNearestDc country:s this_dc:i nearest_dc:i
8e3ca7ee secureValueTypeEmail oSecureValueType
8e5e9873 updateDcOptions oUpdate dc_options:voDcOption
8ea464b6 statsGraph oStatsGraph flags:# json:oDataJSON zoom_token:0s
8ecbfbed updateBotProfileWidget oUpdate flags:# bot_id:l widget:0oBotProfileWidget
8ecf0511 messages.botPreparedInlineMessage omessages.BotPreparedInlineMessage id:s expire_date:i
8ed043b1 wallet.card owallet.Card flags:# stickers:0vowallet.CardSticker bg_nft_item:1owallet.NftItem address:s balance:l
8f079643 channelAdminLogEventActionStopPoll oChannelAdminLogEventAction message:oMessage
8f34b2f5 botBusinessConnection oBotBusinessConnection flags:# disabled:1t connection_id:s user_id:l dc_id:i date:i rights:2oBusinessBotRights
8fd4c4d8 document oDocument flags:# id:l access_hash:l file_reference:b date:i mime_type:s size:l thumbs:0voPhotoSize video_thumbs:1voVideoSize dc_id:i attributes:voDocumentAttribute
8fde504f inputThemeSettings oInputThemeSettings flags:# message_colors_animated:2t base_theme:oBaseTheme accent_color:i outbox_accent_color:3i message_colors:0vi wallpaper:1oInputWallPaper wallpaper_settings:1oWallPaperSettings
8ff2d5f0 pageListOrderedItemBlocks oPageListOrderedItem flags:# checkbox:0t checked:1t num:2s blocks:voPageBlock value:3i type:4s
8ffa9a1f pageBlockSubtitle oPageBlock text:oRichText
]],
[36] = [[

90110467 inputPrivacyValueDisallowUsers oInputPrivacyRule users:voInputUser
9015e101 updateShortSentMessage oUpdates flags:# out:1t id:i pts:i pts_count:i date:i media:9oMessageMedia entities:7voMessageEntity ttl_period:25i
904ac7c7 messageEntityFormattedDate oMessageEntity flags:# relative:0t short_time:1t long_time:2t short_date:3t long_date:4t day_of_week:5t offset:i length:i date:i
904dd49c updateBotChatBoost oUpdate peer:oPeer boost:oBoost qts:i
9083670b storyViewPublicForward oStoryView flags:# blocked:0t blocked_my_stories_from:1t message:oMessage
908c0407 inputBotAppShortName oInputBotApp bot_id:oInputUser short_name:s
909c3f94 paymentRequestedInfo oPaymentRequestedInfo flags:# name:0s phone:1s email:2s shipping_address:3oPostAddress
90a6ca84 messageEmpty oMessage flags:# id:i peer_id:0oPeer
90c467d1 account.emojiStatuses oaccount.EmojiStatuses hash:l statuses:voEmojiStatus
90d7adfa messages.composedMessageWithAI omessages.ComposedMessageWithAI flags:# result_text:oTextWithEntities diff_text:0oTextWithEntities
922e55a9 emailVerificationCode oEmailVerification code:s
922e6e10 updateReadChannelInbox oUpdate flags:# folder_id:0i channel_id:l max_id:i still_unread_count:i pts:i
928e7b55 wallet.userAddresses owallet.UserAddresses addresses:voWalletUserAddress users:voUser
92a72876 messageActionGameScore oMessageAction game_id:l score:i
93037e20 stats.publicForwards ostats.PublicForwards flags:# count:i forwards:voPublicForward next_offset:0s chats:voChat users:voUser
9325705a storyAlbum oStoryAlbum flags:# album_id:i title:s icon_photo:0oPhoto icon_video:1oDocument
933ca597 webDomainException oWebDomainException flags:# domain:s url:s title:s favicon:0l
9375341e updateSavedGifs oUpdate
93773ff5 inlineButtonTypeSwitchInline oInlineButtonType flags:# same_peer:0t query:s peer_types:1voInlineQueryPeerType
93b31848 messageActionRequestedPeerSentMe oMessageAction button_id:i peers:voRequestedPeer
93bd878d chatlists.chatlistUpdates ochatlists.ChatlistUpdates missing_peers:voPeer chats:voChat users:voUser
93bf667f attachMenuBotsBot oAttachMenuBotsBot bot:oAttachMenuBot users:voUser
93c3e27e availableEffect oAvailableEffect flags:# premium_required:2t id:l emoticon:s static_icon_id:0l effect_sticker_id:l effect_animation_id:1l
93cc1f32 help.countriesListNotModified ohelp.CountriesList
]],
[37] = [[

947a12df payments.resaleStarGifts opayments.ResaleStarGifts flags:# count:i gifts:voStarGift next_offset:0s attributes:1voStarGiftAttribute attributes_hash:1l chats:voChat counters:2voStarGiftAttributeCounter users:voUser
9493ff32 messages.sentEncryptedFile omessages.SentEncryptedMessage date:i file:oEncryptedFile
94bd38ed messageActionPinMessage oMessageAction
94ce852a starsGiveawayOption oStarsGiveawayOption flags:# extended:0t default:1t stars:l yearly_boosts:i store_product:2s currency:s amount:l winners:voStarsGiveawayWinnersOption
94d42ee7 channelMessagesFilterEmpty oChannelMessagesFilter
952dc143 walletTransaction oWalletTransaction flags:# incoming:0t gasless:1t failed:2t key_change:5t comment_encrypted:6t suspected_spam:8t id:s amount:l fee:l date:i peer:oWalletTransactionPeer comment:3s tx_hash:4s nft:7owallet.NftItem
957b50fb account.password oaccount.Password flags:# has_recovery:0t has_secure_values:1t has_password:2t current_algo:2oPasswordKdfAlgo srp_B:2b srp_id:2l hint:3s email_unconfirmed_pattern:4s new_algo:oPasswordKdfAlgo new_secure_algo:oSecurePasswordKdfAlgo secure_random:b pending_reset_date:5i login_email_pattern:6s
95ac5ce4 auth.importLoginToken qoauth.LoginToken token:b
95ace84f shareThemeDefault oShareTheme
95b73023 messages.botWidgetQueryAnswer omessages.BotWidgetQueryAnswer flags:# result:0s
95c5346b walletState oWalletState flags:# backup_enabled:0t can_export_phrase:1t can_enable_backup:2t address:s public_key:b balance:l
95d2ac92 messageActionChannelCreate oMessageAction title:s
95ddcf69 messageActionSuggestedPostSuccess oMessageAction price:oStarsAmount
95e3fbef messageActionChatDeletePhoto oMessageAction
95f2bfe4 starsTransactionPeerUnsupported oStarsTransactionPeer
95f389b1 payments.savedStarGifts opayments.SavedStarGifts flags:# count:i chat_notifications_enabled:1B gifts:voSavedStarGift next_offset:0s chats:voChat users:voUser
95fcd1d6 botApp oBotApp flags:# id:l access_hash:l short_name:s title:s description:s photo:oPhoto document:0oDocument hash:l
9609a51c inputMessagesFilterPhotos oMessagesFilter
96151fed privacyKeyProfilePhoto oPrivacyKey
96537bd7 dialogFilterChatlist oDialogFilter flags:# has_my_invites:26t title_noanimate:28t id:i title:oTextWithEntities emoticon:25s color:27i pinned_peers:voInputPeer include_peers:voInputPeer
9664f57f inputMediaEmpty oInputMedia
966e2dbf poll oPoll id:l flags:# closed:0t public_voters:1t multiple_choice:2t quiz:3t open_answers:6t revoting_disabled:7t shuffle_answers:8t hide_results_until_close:9t creator:10t subscribers_only:11t question:oTextWithEntities answers:voPollAnswer close_period:4i close_date:5i countries_iso2:12vs hash:l
967a462e inputWallPaperNoFile oInputWallPaper id:l
9686cb50 textDiff oRichText text:oRichText old_text:oRichText
96929a85 inputBotInlineMessageMediaGeo oInputBotInlineMessage flags:# geo_point:oInputGeoPoint heading:0i period:1i proximity_notification_radius:3i reply_markup:2oReplyMarkup
96d074fd emailVerificationApple oEmailVerification token:s
970708cc help.timezonesListNotModified ohelp.TimezonesList
971fa843 inputMediaGeoLive oInputMedia flags:# stopped:0t geo_point:oInputGeoPoint heading:2i period:1i proximity_notification_radius:3i
972dabbf starGiftAuctionStateFinished oStarGiftAuctionState flags:# start_date:i end_date:i average_price:l listed_count:0i fragment_listed_count:1i fragment_listed_url:1s
97e8bebe notificationSoundDefault oNotificationSound
]],
[38] = [[

9801d2f7 documentAttributeHasStickers oDocumentAttribute
9852d6d2 botCommand oBotCommand flags:# ephemeral:0t command:s description:s
9852f9c6 documentAttributeAudio oDocumentAttribute flags:# voice:10t duration:i title:0s performer:1s waveform:2b
985d3abb updateChannelParticipant oUpdate flags:# via_chatlist:3t channel_id:l date:i actor_id:l user_id:l prev_participant:0oChannelParticipant new_participant:1oChannelParticipant invite:2oExportedChatInvite qts:i
98613ebf passkey oPasskey flags:# id:s name:s date:i software_emoji_id:0l last_usage_date:1i
98657f0d page oPage flags:# part:0t rtl:1t v2:2t url:s blocks:voPageBlock photos:voPhoto documents:voDocument views:3i
9880f658 inputCheckPasswordEmpty oInputCheckPasswordSRP
98986c0d inputInvoicePremiumGiftCode oInputInvoice purpose:oInputStorePaymentPurpose option:oPremiumGiftCodeOption
98a3a840 joinChatBotResultQueued oJoinChatBotResult
98d5ea1d payments.connectedStarRefBots opayments.ConnectedStarRefBots count:i connected_bots:voConnectedBotStarRef users:voUser
98e0d697 messageActionGeoProximityReached oMessageAction from_id:oPeer to_id:oPeer distance:i
98f6ac75 help.promoDataEmpty ohelp.PromoData expires:i
9961bcb4 inputInlineButtonTypeUrlAuth oInlineButtonType flags:# request_write_access:0t fwd_text:1s url:s bot:2oInputUser
99622c0c peerNotifySettings oPeerNotifySettings flags:# show_previews:0B silent:1B mute_until:2i ios_sound:3oNotificationSound android_sound:4oNotificationSound other_sound:5oNotificationSound stories_muted:6B stories_hide_sender:7B stories_ios_sound:8oNotificationSound stories_android_sound:9oNotificationSound stories_other_sound:10oNotificationSound
997275b5 boolTrue oBool
998d6636 account.savedMusicIds oaccount.SavedMusicIds ids:vl
99a48f23 secureValueTypeInternalPassport oSecureValueType
99c1d49d jsonObject oJSONValue value:voJSONObjectValue
99e3806a secureValueTypePassportRegistration oSecureValueType
99e41707 wallet.proofChallenge owallet.ProofChallenge payload:s expires:i domain:s
99ea331d starGiftUpgradePrice oStarGiftUpgradePrice date:i upgrade_stars:l
9a082f8e walletOnchainGiftActionDelist oWalletOnchainGiftAction
9a0b48b8 inputInvoiceStarGiftPrepaidUpgrade oInputInvoice peer:oInputPeer hash:s
9a23af21 account.resolvedBusinessChatLinks oaccount.ResolvedBusinessChatLinks flags:# peer:oPeer message:s entities:0voMessageEntity chats:voChat users:voUser
9a35e999 peerStories oPeerStories flags:# peer:oPeer max_read_id:0i stories:voStoryItem
9a3bfd99 messages.highScores omessages.HighScores scores:voHighScore users:voUser
9a3d8c6d account.themes oaccount.Themes hash:l themes:voTheme
9a422c20 updateRecentStickers oUpdate
9a5c33e5 account.passwordSettings oaccount.PasswordSettings flags:# email:0s secure_settings:1oSecureSecretSettings
9a9d77e0 prepaidStarsGiveaway oPrepaidGiveaway id:l stars:l quantity:i boosts:i date:i
9aa4ce9f messages.sponsoredMessages omessages.SponsoredMessages flags:# posts_between:0i start_delay:1i between_delay:2i first_after_posts:3i messages:voSponsoredMessage chats:voChat users:voUser
9ab0feaf channels.channelParticipants ochannels.ChannelParticipants count:i participants:voChannelParticipant chats:voChat users:voUser
9ae228e2 premium.myBoosts opremium.MyBoosts my_boosts:voMyBoost chats:voChat users:voUser
9b00622b inputRichFilePhoto oInputRichFile id:s photo:oInputPhoto
9b69e34b messageEntityPhone oMessageEntity offset:i length:i
9b89f93a inputReportReasonCopyright oReportReason
9b9240a6 updateBotWebhookJSONQuery oUpdate query_id:l data:oDataJSON timeout:i
9bad6414 aiComposeToneDefault oAiComposeTone tone:s emoji_id:l title:s
9bed434d inputWebDocument oInputWebDocument url:s size:i mime_type:s attributes:voDocumentAttribute
9beee140 buttonTypeRequestGeoLocation oButtonType
9bf8bb95 textStrike oRichText text:oRichText
]],
[39] = [[

9c4e7e8b messageEntityUnderline oMessageEntity offset:i length:i
9cb1d4fa draftMessage oDraftMessage flags:# no_webpage:1t invert_media:6t reply_to:4oInputReplyTo message:s entities:3voMessageEntity media:5oInputMedia date:i effect:7l suggested_post:8oSuggestedPost rich_message:9oRichMessage ai_style:10oInputAiComposeStyle
9cb9b2ec walletStateEmpty oWalletState flags:# creating:0t
9cc123c7 phoneConnection oPhoneConnection flags:# tcp:0t id:l ip:s ipv6:s port:i peer_tag:b
9cd81144 messages.chatsSlice omessages.Chats count:i chats:voChat
9d04af9b statsGroupTopPoster oStatsGroupTopPoster user_id:l messages:i avg_chars:i
9d1dbd26 phone.groupCallStars ophone.GroupCallStars total_stars:l top_donors:voGroupCallDonor chats:voChat users:voUser
9d2216e0 updateGroupCall oUpdate flags:# live_story:2t peer:1oPeer call:oGroupCall
9d2a81e3 secureValueTypePersonalDetails oSecureValueType
9d2eac97 textMath oRichText source:s
9d6b13b0 starGiftCollection oStarGiftCollection flags:# collection_id:i title:s icon:0oDocument gifts_count:i hash:l
9d84f3db inputStickerSetThumb oInputFileLocation stickerset:oInputStickerSet thumb_version:i
9da1cd6c messageActionPollAppendAnswer oMessageAction answer:oPollAnswer
9ddb347c updateBotNewBusinessMessage oUpdate flags:# connection_id:s message:oMessage reply_to_message:0oMessage qts:i
9de7a269 inputStickerSetID oInputStickerSet id:l access_hash:l
9e727aad phone.groupCall ophone.GroupCall call:oGroupCall participants:voGroupCallParticipant participants_next_offset:s chats:voChat users:voUser
9e84bc99 updateReadHistoryInbox oUpdate flags:# folder_id:0i peer:oPeer top_msg_id:1i max_id:i still_unread_count:i pts:i pts_count:i
9e8fa6d3 messages.favedStickersNotModified omessages.FavedStickers
9ec7863d inputReportReasonPersonalDetails oReportReason
9ec8c6a8 onrampMethodAvailability oOnrampMethodAvailability flags:# available:0t payment_method:s
9eddf188 inputMessagesFilterDocument oMessagesFilter
9f071957 messages.availableReactionsNotModified omessages.AvailableReactions
9f120418 chatBannedRights oChatBannedRights flags:# view_messages:0t send_messages:1t send_media:2t send_stickers:3t send_gifs:4t send_games:5t send_inline:6t embed_links:7t send_polls:8t change_info:10t invite_users:15t pin_messages:17t manage_topics:18t send_photos:19t send_videos:20t send_roundvideos:21t send_audios:22t send_voices:23t send_docs:24t send_plain:25t edit_rank:26t send_reactions:27t manage_linked_peers:28t until_date:i
9f2221c9 inputWebFileGeoPointLocation oInputWebFileLocation geo_point:oInputGeoPoint access_hash:l w:i h:i zoom:i scale:i
9f2504e4 starGiftAttributeBackdrop oStarGiftAttribute name:s backdrop_id:i center_color:i edge_color:i pattern_color:i text_color:i rarity:oStarGiftAttributeRarity
9f27d26e profileTabMusic oProfileTab
9f7783f7 walletTransactionPeerStaking oWalletTransactionPeer action:oWalletStakingAction
9f812b08 updateMonoForumNoPaidException oUpdate flags:# exception:0t channel_id:l saved_peer_id:oPeer
9f84f49e messageMediaUnsupported oMessageMedia
9fbab604 messageActionHistoryClear oMessageAction
9fbbf1f7 phoneCallDiscardReasonMigrateConferenceCall oPhoneCallDiscardReason slug:s
9fc00e65 inputMessagesFilterVideo oMessagesFilter
9fc55fde inputMediaTodo oInputMedia todo:oTodoList
9fd40bd8 notifyPeer oNotifyPeer peer:oPeer
]],
[40] = [[

a0058751 payments.paymentForm opayments.PaymentForm flags:# can_save_credentials:2t password_missing:3t form_id:l bot_id:l title:s description:s photo:5oWebDocument invoice:oInvoice provider_id:l url:s native_provider:4s native_params:4oDataJSON additional_methods:6voPaymentFormMethod saved_info:0oPaymentRequestedInfo saved_credentials:1voPaymentSavedCredentials users:voUser
a00e67d6 theme oTheme flags:# creator:0t default:1t for_chat:5t id:l access_hash:l slug:s title:s document:2oDocument settings:3voThemeSettings emoticon:6s installs_count:4i
a02a982e updateBotDeleteBusinessMessage oUpdate connection_id:s peer:oPeer messages:vi qts:i
a03e5b85 replyKeyboardHide oReplyMarkup flags:# selective:2t
a0624cf7 businessBotRights oBusinessBotRights flags:# reply:0t read_messages:1t delete_sent_messages:2t delete_received_messages:3t edit_name:4t edit_bio:5t edit_profile_photo:6t edit_username:7t view_gifts:8t sell_gifts:9t change_gift_settings:10t transfer_and_upgrade_gifts:11t transfer_stars:12t manage_stories:13t
a098d6af help.passportConfig ohelp.PassportConfig hash:i countries_langs:oDataJSON
a0ba4f17 payments.starGiftCollectionsNotModified opayments.StarGiftCollections
a0d0744b secureValueTypeIdentityCard oSecureValueType
a0f4cb4f messages.getDialogs qomessages.Dialogs flags:# exclude_pinned:0t folder_id:1i offset_date:i offset_id:i offset_peer:oInputPeer limit:i hash:l
a1144770 secureValueErrorTranslationFile oSecureValueError type:oSecureValueType file_hash:b text:s
a12aefff botVerifierSettings oBotVerifierSettings flags:# can_modify_custom_description:1t icon:l company:s custom_description:0oTextWithEntities
a15f8513 tonConnectRequest oTonConnectRequest flags:# session_id:l msg_id:i body:b expires:i topic:0s trace_id:1s
a187d66f sendMessageRecordVideoAction oSendMessageAction
a20db0e5 updateDeleteMessages oUpdate messages:vi pts:i pts_count:i
a229dd06 updateConfig oUpdate
a22cbd96 chatInviteExported oExportedChatInvite flags:# revoked:0t permanent:5t request_needed:6t link:s admin_id:l date:i start_date:4i expire_date:1i usage_limit:2i usage:3i requested:7i subscription_expired:10i title:8s subscription_pricing:9oStarsSubscriptionPricing
a24de717 messages.checkedHistoryImportPeer omessages.CheckedHistoryImportPeer confirm_text:s
a26156c0 textCustomEmoji oRichText document_id:l alt:s
a2a5371e peerChannel oPeer channel_id:l
a2c0f695 profileTabGifs oProfileTab
a2e214a4 inputCollectiblePhone oInputCollectible phone:s
a384b779 receivedNotifyMessage oReceivedNotifyMessage id:i flags:i
a388a368 payments.starGiftsNotModified opayments.StarGifts
a3b54985 channelParticipantsKicked oChannelParticipantsFilter q:s
a3d1cb80 reactionCount oReactionCount flags:# chosen_order:0i reaction:oReaction count:i
]],
[41] = [[

a416ac81 auth.sentCodeTypeSmsWord oauth.SentCodeType flags:# beginning:0s
a437c3ed wallPaper oWallPaper id:l flags:# creator:0t default:1t pattern:3t dark:4t access_hash:l slug:s document:oDocument settings:2oWallPaperSettings
a438619d inlineButtonTypeDisabled oInlineButtonType
a43f30cc messageActionChatDeleteUser oMessageAction user_id:l
a44f3ef6 pageBlockMap oPageBlock geo:oGeoPoint zoom:i w:i h:i caption:oPageCaption
a477288f updateGroupCallChainBlocks oUpdate call:oInputGroupCall sub_chain_id:i blocks:vb next_offset:i
a486b761 privacyKeyAbout oPrivacyKey
a4a79376 updateReadMonoForumOutbox oUpdate channel_id:l saved_peer_id:oPeer read_max_id:i
a4dd4c08 inputPrivacyKeyForwards oInputPrivacyKey
a5491dea auth.sentCodeTypeSetUpEmailRequired oauth.SentCodeType flags:# apple_signin_allowed:0t google_signin_allowed:1t
a56c2a3e updates.state oupdates.State pts:i qts:i date:i seq:i unread_count:i
a575739d emojiURL oEmojiURL url:s
a57a7dad auth.importAuthorization qoauth.Authorization id:l bytes:b
a584b019 updateStarsRevenueStatus oUpdate peer:oPeer status:oStarsRevenueStatus
a5b45e2b textDate oRichText flags:# relative:0t short_time:1t long_time:2t short_date:3t long_date:4t day_of_week:5t text:oRichText date:i
a5d72105 updateDialogFilterOrder oUpdate order:vi
a5f07e08 updateInlineBotWidgetQuery oUpdate flags:# query_id:l query_type:oWidgetQueryType user_id:l inline_message_id:oInputBotInlineMessageID chat_instance:l chat_type:s data:b widget_id:0l wallet_card:1owallet.Card
a6341782 messages.discussionMessage omessages.DiscussionMessage flags:# messages:voMessage max_id:0i read_inbox_max_id:1i read_outbox_max_id:2i unread_count:i chats:voChat users:voUser
a6751e66 inputStorePaymentPremiumSubscription oInputStorePaymentPurpose flags:# restore:0t upgrade:1t
a676a322 inputMessageID oInputMessage id:i
a677244f auth.sendCode qoauth.SentCode phone_number:s api_id:i api_hash:s settings:oCodeSettings
a6edbffd inputBotInlineMessageMediaContact oInputBotInlineMessage flags:# phone_number:s first_name:s last_name:s vcard:s reply_markup:2oReplyMarkup
a6f8f452 webAuthorization oWebAuthorization hash:l bot_id:l domain:s browser:s platform:s date_created:i date_active:i ip:s region:s
a749f3e5 messages.peerDialogs omessages.PeerDialogs flags:# topics:0voForumTopic dialogs:voDialog messages:voMessage chats:voChat users:voUser state:oupdates.State
a7848924 updateUserName oUpdate user_id:l first_name:s last_name:s usernames:voUsername
]],
[42] = [[

a8008cd8 encryptedFile oEncryptedFile id:l access_hash:l size:l dc_id:i key_fingerprint:i
a80f51e4 messageActionGiveawayLaunch oMessageAction flags:# stars:0l
a82101f0 inputAiComposeStyle oInputAiComposeStyle flags:# emojify:2t proofread:3t tone:0oInputAiComposeTone to_lang:1s
a8406ca9 topPeerCategoryForwardUsers oTopPeerCategory
a8718dc5 pageBlockEmbed oPageBlock flags:# full_width:0t allow_scrolling:3t url:1s html:2s poster_photo_id:4l w:5i h:5i caption:oPageCaption
a8763ab5 inputMediaDocument oInputMedia flags:# spoiler:2t id:oInputDocument video_cover:3oInputPhoto video_timestamp:4i ttl_seconds:0i query:1s
a87b0a1c inputPeerUserFromMessage oInputPeer peer:oInputPeer msg_id:i user_id:l
a8852491 messageMediaPaidMedia oMessageMedia stars_amount:l extended_media:voMessageExtendedMedia
a8a3c699 messageActionGiftTon oMessageAction flags:# currency:s amount:l crypto_currency:s crypto_amount:l transaction_id:0s
a8ae1cac updateWalletGaslessInfo oUpdate flags:# available:0t left:i reset_at:i min_amount:l relayer_address:s
a8d864a7 inputBotInlineResultPhoto oInputBotInlineResult id:s type:s photo:oInputPhoto send_message:oInputBotInlineMessage
a920bd7a inputBotAppID oInputBotApp id:l access_hash:l
a927fec5 messages.inactiveChats omessages.InactiveChats dates:vi chats:voChat users:voUser
a937c7be inputSendMessageRichMessageDraftAction oSendMessageAction flags:# can_stop:0t keep_on_stop:1t random_id:l rich_message:oInputRichMessage
a9478a1a channelParticipantSelf oChannelParticipant flags:# via_request:0t user_id:l inviter_id:l date:i subscription_until_date:1i rank:2s
a99fca4f upload.cdnFile oupload.CdnFile bytes:b
a9ce6e95 messages.forumTopics omessages.ForumTopics flags:# order_by_create_date:0t top_icons:1vl count:i topics:voForumTopic messages:voMessage chats:voChat users:voUser pts:i
a9d6db1f urlAuthResultDefault oUrlAuthResult
a9e0f526 updateBotProfileWidgetQuery oUpdate flags:# query_id:l query_type:oWidgetQueryType user_id:l data:b wallet_card:0owallet.Card
aa073beb messageMediaGiveaway oMessageMedia flags:# only_new_subscribers:0t winners_are_visible:2t channels:vl countries_iso2:1vs prize_description:3s quantity:i months:4i stars:5l until_date:i
aa0cd9e4 sendMessageUploadDocumentAction oSendMessageAction progress:i
aa472651 dialogFilter oDialogFilter flags:# contacts:0t non_contacts:1t groups:2t broadcasts:3t bots:4t exclude_muted:11t exclude_read:12t exclude_archived:13t title_noanimate:28t id:i title:oTextWithEntities emoticon:25s color:27i pinned_peers:voInputPeer include_peers:voInputPeer exclude_peers:voInputPeer
aa5f789c stories.storyReactionsList ostories.StoryReactionsList flags:# count:i reactions:voStoryReaction chats:voChat users:voUser next_offset:0s
aa73cfff inputSimInfo oInputSimInfo flags:# ambiguous:1t subscription_id:0i carrier:2s ios_token:3s
aa963b05 storage.fileUnknown ostorage.FileType
aacfff84 buttonTypeRequestPoll oButtonType flags:# quiz:0B
aaeadce0 shareThemeBackdrops oShareThemeBackdrops hash:i backdrops:voShareThemeBackdropOption
ab03c6d9 auth.sentCodeTypeFlashCall oauth.SentCodeType pattern:s
ab0f6b1e updatePhoneCall oUpdate phone_call:oPhoneCall
ab339c00 profileTabFiles oProfileTab
ab661b5b topPeerCategoryBotsPM oTopPeerCategory
ab7ec0a0 encryptedChatEmpty oEncryptedChat id:i
]],
[43] = [[

ac072444 updateStarGiftCraftFail oUpdate
ac1f1fcd messageActionPaidMessagesRefunded oMessageAction count:i stars:l
ac21d3ce updateBotMessageReaction oUpdate peer:oPeer msg_id:i date:i actor:oPeer old_reactions:voReaction new_reactions:voReaction qts:i
ac5c1af7 businessLocation oBusinessLocation flags:# geo_point:0oGeoPoint address:s
ac6a83aa textAutoUrl oRichText text:oRichText
ac8dfe19 toncenter.apiResponse otoncenter.ApiResponse response:oDataJSON
acfa1a7e inputMessageCallbackQuery oInputMessage id:i query_id:l
ad01d61d authorization oAuthorization flags:# current:0t official_app:1t password_pending:2t encrypted_requests_disabled:3t call_requests_disabled:4t unconfirmed:5t sim_bind_primary:6t hash:l device_model:s platform:s system_version:s api_id:i app_name:s app_version:s date_created:i date_active:i ip:s country:s region:s
ad253d78 codeSettings oCodeSettings flags:# allow_flashcall:0t current_number:1t allow_app_hash:4t allow_missed_call:5t allow_firebase:7t unknown_number:9t logout_tokens:6vb token:8s app_sandbox:8B
ad2e1cd8 account.authorizationForm oaccount.AuthorizationForm flags:# required_types:voSecureRequiredType values:voSecureValue errors:voSecureValueError users:voUser privacy_policy_url:0s
ad628cc8 messageExtendedMediaPreview oMessageExtendedMedia flags:# w:0i h:0i thumb:1oPhotoSize video_duration:2i
ad798849 channels.sponsoredMessageReportResultReported ochannels.SponsoredMessageReportResult
ad8c9a23 channels.getMessages qomessages.Messages channel:oInputChannel id:voInputMessage
adec6ebe help.peerColorOption ohelp.PeerColorOption flags:# hidden:0t color_id:i colors:1ohelp.PeerColorSet dark_colors:2ohelp.PeerColorSet channel_min_level:3i group_min_level:4i
adf44ee3 inputReportReasonChildAbuse oReportReason
ae152a69 joinChatBotResultApproved oJoinChatBotResult
ae168909 channelAdminLogEventActionDeleteTopic oChannelAdminLogEventAction topic:oForumTopic
ae1e508d storage.filePdf ostorage.FileType
ae3f101d updatePeerWallpaper oUpdate flags:# wallpaper_overridden:1t peer:oPeer wallpaper:0oWallPaper
aeaf9e74 updateSavedDialogPinned oUpdate flags:# pinned:0t peer:oDialogPeer
aeb00b34 messages.getFullChat qomessages.ChatFull chat_id:l
aed0cbd9 payments.exportedInvoice opayments.ExportedInvoice url:s
aed6dbb2 maskCoords oMaskCoords n:i x:d y:d zoom:d
aee69d68 inputPrivacyKeyVoiceMessages oInputPrivacyKey
aef6abbc payments.starGiftActiveAuctions opayments.StarGiftActiveAuctions auctions:voStarGiftActiveAuctionState users:voUser chats:voChat
af0a4a08 messages.getForumTopicsByID qomessages.ForumTopics peer:oInputPeer topics:vi
afb6144a channelAdminLogEventActionParticipantJoinByRequest oChannelAdminLogEventAction invite:oExportedChatInvite approved_by:l
afc79cd6 textButton oRichText flags:# text:oRichText type:oInlineButtonType style:0oRichButtonStyle
afe5623f phone.joinAsPeers ophone.JoinAsPeers peers:voPeer chats:voChat users:voUser
aff56398 starGiftBackground oStarGiftBackground center_color:i edge_color:i text_color:i
]],
[44] = [[

b00c47a2 messageActionPrizeStars oMessageAction flags:# unclaimed:0t stars:l transaction_id:s boost_peer:oPeer giveaway_msg_id:i
b05ac6b1 sendMessageChooseStickerAction oSendMessageAction
b06fdbdf messages.reactionsNotModified omessages.Reactions
b07ed085 messageActionNewCreatorPending oMessageAction new_creator_id:l
b0bdeac5 storyView oStoryView flags:# blocked:0t blocked_my_stories_from:1t user_id:l date:i reaction:2oReaction
b0d13e47 webPagePending oWebPage flags:# id:l url:0s date:i
b0d1865b channelParticipantsBots oChannelParticipantsFilter
b1434d4a updateSentWalletTransaction oUpdate flags:# gasless:0t msg_hash:s transaction:1oWalletTransaction
b1b8cc83 user oUser flags:# self:10t contact:11t mutual_contact:12t deleted:13t bot:14t bot_chat_history:15t bot_nochats:16t verified:17t restricted:18t min:20t bot_inline_geo:21t support:23t scam:24t apply_min_photo:25t fake:26t bot_attach_menu:27t premium:28t attach_menu_enabled:29t flags2:# bot_can_edit:33t close_friend:34t stories_hidden:35t stories_unavailable:36t contact_require_premium:42t bot_business:43t bot_has_main_app:45t bot_forum_view:48t bot_forum_can_manage_topics:49t bot_can_manage_bots:50t bot_guestchat:51t bot_guard:52t bot_forum_sidebar:54t id:l access_hash:0l first_name:1s last_name:2s username:3s phone:4s photo:5oUserProfilePhoto status:6oUserStatus bot_info_version:14i restriction_reason:18voRestrictionReason bot_inline_placeholder:19s lang_code:22s emoji_status:30oEmojiStatus usernames:32voUsername stories_max_id:37oRecentStory color:40oPeerColor profile_color:41oPeerColor bot_active_users:44i bot_verification_icon:46l send_paid_messages_stars:47l linked_community_id:53l
b1c3caa7 channelAdminLogEventActionChangeStickerSet oChannelAdminLogEventAction prev_stickerset:oInputStickerSet new_stickerset:oInputStickerSet
b1db7c7e inputNotifyBroadcasts oInputNotifyPeer
b1e5b0c4 feed.hiddenChannel ofeed.HiddenChannel peer:oPeer hidden_at:i
b22083a6 updateNewBotConnection oUpdate flags:# confirmed:0t bot_id:l date:1i device:1s location:1s
b23fc698 updateChannelAvailableMessages oUpdate channel_id:l available_min_id:i
b2539d54 prepaidGiveaway oPrepaidGiveaway id:l months:i quantity:i date:i
b282217f inputMediaAreaVenue oMediaArea coordinates:oMediaAreaCoordinates query_id:l result_id:s
b2a2f663 geoPoint oGeoPoint flags:# long:d lat:d access_hash:l accuracy_radius:0i
b2a7386b attachMenuBotIcon oAttachMenuBotIcon flags:# name:s icon:oDocument colors:0voAttachMenuBotIconColor
b2b15770 replyInlineMarkup oReplyMarkup flags:# force_reply:5t rows:voKeyboardInlineButtonRow
b2da71d2 recentMeUrlChat oRecentMeUrl url:s chat_id:l
b3134d9d contacts.found ocontacts.Found my_results:voPeer results:voPeer chats:voChat users:voUser
b320aadb secureValueTypePhone oSecureValueType
b373fe68 updateBotWidgetQuery oUpdate flags:# query_id:l query_type:oWidgetQueryType user_id:l peer:oPeer msg_id:i chat_instance:l chat_type:s data:b widget_id:0l wallet_card:1owallet.Card
b37794af auth.sentCodeTypeSmsPhrase oauth.SentCodeType flags:# beginning:0s
b390dc08 pageRelatedArticle oPageRelatedArticle flags:# url:s webpage_id:l title:0s description:1s photo_id:2l author:3s published_date:4i
b3a07661 messageActionGroupCallScheduled oMessageAction call:oInputGroupCall schedule_date:i
b3cea0e4 storage.fileMp4 ostorage.FileType
b3fb5361 emojiLanguage oEmojiLanguage lang_code:s
]],
[45] = [[

b4073647 username oUsername flags:# editable:0t active:1t deletable:2t expired:3t username:s
b41d3272 inlineButtonTypeCopy oInlineButtonType copy_text:s
b425cfe1 payments.paymentFormStarGift opayments.PaymentForm form_id:l invoice:oInvoice
b434e2b8 auth.exportedAuthorization oauth.ExportedAuthorization id:l bytes:b
b43df56c inputBotInlineMessageRichMessage oInputBotInlineMessage flags:# reply_markup:2oReplyMarkup rich_message:oInputRichMessage
b457b375 starsTransactionPeerAppStore oStarsTransactionPeer
b45c69d1 messages.affectedHistory omessages.AffectedHistory pts:i pts_count:i offset:i
b4608969 channelParticipantsAdmins oChannelParticipantsFilter
b4a2e88d updateEncryption oUpdate chat:oEncryptedChat date:i
b4ae666f businessChatLink oBusinessChatLink flags:# link:s message:s entities:0voMessageEntity title:1s views:i
b4afcfb0 updatePeerLocated oUpdate peers:voPeerLocated
b4c38cb5 messageActionWebViewDataSent oMessageAction text:s
b4c83b4c notifyUsers oNotifyPeer
b4d5d859 payments.suggestedStarRefBots opayments.SuggestedStarRefBots flags:# count:i suggested_bots:voStarRefProgram users:voUser next_offset:0s
b4f67e93 requirementToContactPaidMessages oRequirementToContact stars_amount:l
b52c939d contacts.topPeersDisabled ocontacts.TopPeers
b532772b pageBlockHeading4 oPageBlock text:oRichText
b549da53 inputMessagesFilterRoundVideo oMessagesFilter
b54b5acf peerColor oPeerColor flags:# color:0i background_emoji_id:1l
b5704d14 feed.feedMessages ofeed.FeedMessages flags:# settings:oFeedSettings max_position:0oFeedPosition min_position:1oFeedPosition read_max_position:2oFeedPosition messages:voMessage chats:voChat users:voUser
b57295d5 inlineBotWebView oInlineBotWebView text:s url:s
b5a1ce5a messageActionChatEditTitle oMessageAction title:s
b5aefd7d updateBotShippingQuery oUpdate query_id:l user_id:l payload:b shipping_address:oPostAddress
b60f5918 users.getFullUser qousers.UserFull id:oInputUser
b61725ae updateForYouSettings oUpdate settings:oFeedSettings
b6213cdf shippingOption oShippingOption id:s title:s prices:voLabeledPrice
b637edaf statsDateRangeDays oStatsDateRangeDays min_date:i max_date:i
b658f23e updateDialogUnreadMark oUpdate flags:# unread:0t peer:oDialogPeer saved_peer_id:1oPeer
b665902e sendMessageEmojiInteractionSeen oSendMessageAction emoticon:s
b69b72d7 messages.chatAdminsWithInvites omessages.ChatAdminsWithInvites admins:voChatAdminWithInvites users:voUser
b6aef7b0 messageActionEmpty oMessageAction
b6c4f543 messages.messageViews omessages.MessageViews views:voMessageViews chats:voChat users:voUser
b6cc2d5c messagePeerVote oMessagePeerVote peer:oPeer option:b date:i
b6d915d7 inputBotInlineMessageID64 oInputBotInlineMessageID dc_id:i owner_id:l id:i access_hash:l
b71e767a jsonString oJSONValue value:s
b7263f6d account.savedRingtone oaccount.SavedRingtone
b74ba9d2 contacts.contactsNotModified ocontacts.Contacts
b75f99a9 updateReadChannelOutbox oUpdate channel_id:l max_id:i
b78fca40 updates.difference oupdates.Difference flags:# topics:0voForumTopic new_messages:voMessage new_encrypted_messages:voEncryptedMessage other_updates:voUpdate chats:voChat users:voUser state:oupdates.State
b7b31ea8 baseThemeNight oBaseTheme
b7e085fe auth.exportLoginToken qoauth.LoginToken api_id:i api_hash:s except_ids:vl
]],
[46] = [[

b81c7034 sendAsPeer oSendAsPeer flags:# premium_required:0t peer:oPeer
b826e150 storyFwdHeader oStoryFwdHeader flags:# modified:3t from:0oPeer from_name:1s story_id:2i
b88cf373 businessBotRecipients oBusinessBotRecipients flags:# existing_chats:0t new_chats:1t contacts:2t non_contacts:3t exclude_selected:5t users:4vl exclude_users:6vl
b8905fb2 privacyValueAllowUsers oPrivacyRule users:vl
b89bfccf factCheck oFactCheck flags:# need_check:0t country:1s text:1oTextWithEntities hash:l
b8bc5b0c inputNotifyPeer oInputNotifyPeer peer:oInputPeer
b8d0afdf accountDaysTTL oAccountDaysTTL days:i
b8ea86a9 inputPeerColorCollectible oPeerColor collectible_id:l
b9196e57 messages.widgetPublicDataNotModified omessages.WidgetPublicData period:i
b91bbd3a messageActionSetChatTheme oMessageAction theme:oChatTheme
b92c09e2 recentMeUrlUser oRecentMeUrl url:s user_id:l
b940c666 messageMediaGeoLive oMessageMedia flags:# geo:oGeoPoint heading:0i period:i proximity_notification_radius:1i
b956812d textBankCard oRichText text:oRichText
b98886cf inputUserEmpty oInputUser
b98cd696 profileTabPosts oProfileTab
b9aa606a botCommandScopeChatAdmins oBotCommandScope
b9c0639a peerColorCollectible oPeerColor flags:# collectible_id:l gift_emoji_id:l background_emoji_id:l accent_color:i colors:vi dark_accent_color:0i dark_colors:1vi
b9cfc48d updateBotCallbackQuery oUpdate flags:# query_id:l user_id:l peer:oPeer msg_id:i chat_instance:l data:0b game_short_name:1s
ba7bb15e pollResults oPollResults flags:# min:0t has_unread_votes:6t can_view_stats:7t results:1voPollAnswerVoters total_voters:2i recent_voters:3voPeer solution:4s solution_entities:4voMessageEntity solution_media:5oMessageMedia
baa17834 botInlineMessageWidget oBotInlineMessage flags:# invert_media:5t width:i height:i payload:b public_data:0s public_data_hash:0l chat_data:1s reply_markup:2oReplyMarkup widget_id:3l message:s entities:4voMessageEntity
baa57628 autoDownloadSettings oAutoDownloadSettings flags:# disabled:0t video_preload_large:1t audio_preload_next:2t phonecalls_less_data:3t stories_preload:4t photo_size_max:i video_size_max:l file_size_max:l video_upload_maxbitrate:i small_queue_active_operations_max:i large_queue_active_operations_max:i
baafe5e0 pageBlockAuthorDate oPageBlock author:oRichText published_date:i
bac3a61a reactionNotificationsFromContacts oReactionNotificationsFrom
bad07584 inputDocumentFileLocation oInputFileLocation id:l access_hash:l file_reference:b thumb_size:s
bad88395 inputMessageReplyTo oInputMessage id:i
baf39d8b richMessage oRichMessage flags:# rtl:0t part:1t blocks:voPageBlock photos:voPhoto documents:voDocument
baff072f pageBlockHeading1 oPageBlock text:oRichText
bb6ae88d channelParticipantsContacts oChannelParticipantsFilter q:s
bb92ba95 messageEntityUnknown oMessageEntity offset:i length:i
bb9bb9a5 updatePeerHistoryTTL oUpdate flags:# peer:oPeer ttl_period:0i
bbab2643 storyReactionPublicForward oStoryReaction message:oMessage
bbb078dd updateMessageWidgetData oUpdate flags:# peer:oPeer msg_id:i public_data:0s public_data_hash:0l chat_data:1s pts:i pts_count:i
bbb6b4a3 starsAmount oStarsAmount amount:l nanos:i
bbcce4c2 payments.currencyRates opayments.CurrencyRates rates:voCurrencyRate
bbf2dda0 securePasswordKdfAlgoPBKDF2HMACSHA512iter100000 oSecurePasswordKdfAlgo salt:b
bbf51685 emailVerifyPurposePassport oEmailVerifyPurpose
]],
[47] = [[

bc0a57dc recentMeUrlStickerSet oRecentMeUrl url:s set:oStickerSetCovered
bc2eab30 privacyKeyStatusTimestamp oPrivacyKey
bc799737 boolFalse oBool
bd17a14a topPeerCategoryGroups oTopPeerCategory
bd2a0840 inputPeerChannelFromMessage oInputPeer peer:oInputPeer msg_id:i channel_id:l
bd47cbad messageActionChatCreate oMessageAction title:s users:vl
bd610bc9 messageEntityBold oMessageEntity offset:i length:i
bd74cf49 storyViewPublicRepost oStoryView flags:# blocked:0t blocked_my_stories_from:1t peer_id:oPeer story:oStoryItem
bd8367b9 updateChatParticipantRank oUpdate chat_id:l user_id:l rank:s version:i
bd87cb6c savedDialog oSavedDialog flags:# pinned:2t peer:oPeer top_message:i
bdac7e70 updateJoinChatWebViewDecision oUpdate peer:oPeer query_id:l result:oJoinChatBotResult
bdc597b4 inputPrivacyKeyNoPaidMessages oInputPrivacyKey
bdc62dcc messages.exportedChatInvites omessages.ExportedChatInvites count:i invites:voExportedChatInvite users:voUser
bdca6167 urlAuthResultRequest oUrlAuthResult flags:# request_write_access:0t request_phone_number:1t match_codes_first:5t is_app:6t request_wallet:8t bot:oUser domain:s browser:2s platform:2s ip:2s region:2s match_codes:3vs user_id_hint:4l verified_app_name:7s tc_session_id:9l tc_client_id:10s
bdcdaec0 inputChatUploadedPhoto oInputChatPhoto flags:# file:0oInputFile video:1oInputFile video_start_ts:2d video_emoji_markup:3oVideoSize
bddb616e messages.availableEffects omessages.AvailableEffects hash:i effects:voAvailableEffect documents:voDocument
bddcc510 inputBotInlineMessageMediaWebPage oInputBotInlineMessage flags:# invert_media:3t force_large_media:4t force_small_media:5t optional:6t message:s entities:1voMessageEntity url:s reply_markup:2oReplyMarkup
bde90a8d wallet.existingBalance owallet.ExistingBalance flags:# has_balance:0t url:s
bdf9653b game oGame flags:# id:l access_hash:l short_name:s title:s description:s photo:oPhoto document:0oDocument
bdfb0426 inputPrivacyKeyChatInvite oInputPrivacyKey
be098173 account.chatThemes oaccount.ChatThemes flags:# hash:l themes:voChatTheme chats:voChat users:voUser next_offset:0s
be376999 notifyCommunity oNotifyPeer community_id:l
be382906 messages.featuredStickers omessages.FeaturedStickers flags:# premium:0t hash:l count:i sets:voStickerSetCovered unread:vl
be4e0ef8 channelAdminLogEventActionChangeAvailableReactions oChannelAdminLogEventAction prev_value:oChatReactions new_value:oChatReactions
be5335be upload.getFile qoupload.File flags:# precise:0t cdn_supported:1t location:oInputFileLocation offset:l limit:i
be82db9c mediaAreaVenue oMediaArea coordinates:oMediaAreaCoordinates geo:oGeoPoint title:s address:s provider:s venue_id:s venue_type:s
bea16ebd feed.forYouFeed ofeed.ForYouFeed flags:# items:voFeedItem chats:voChat users:voUser recommendation_id:0l
bec268ef updateNotifySettings oUpdate peer:oNotifyPeer notify_settings:oPeerNotifySettings
bedc9822 statsGraphError oStatsGraph error:s
bf0693d4 messageEntityStrike oMessageEntity offset:i length:i
bf4dea82 pageBlockTable oPageBlock flags:# bordered:0t striped:1t compact:2t title:oRichText rows:voPageTableRow
bf7d6572 messageActionNoForwardsToggle oMessageAction prev_value:B new_value:B
bf9459b7 invokeWithoutUpdates qoX query:q
bfb5ad8b channelLocationEmpty oChannelLocation
bfb9f457 help.passportConfigNotModified ohelp.PassportConfig
bfd02da2 inlineButtonTypeUrlAuth oInlineButtonType flags:# fwd_text:0s url:s button_id:i
bfd064ec pageBlockHeader oPageBlock text:oRichText
]],
[48] = [[

c000bba2 auth.sentCodeTypeSms oauth.SentCodeType length:i
c007cec3 notifyChats oNotifyPeer
c01a597a buttonTypeSimpleWebView oButtonType url:s
c01f6fe8 messages.savedDialogsNotModified omessages.SavedDialogs count:i
c070d93e pageBlockPreformatted oPageBlock text:oRichText language:s
c077ec01 availableReaction oAvailableReaction flags:# inactive:0t premium:2t reaction:s title:s static_icon:oDocument appear_animation:oDocument select_animation:oDocument activate_animation:oDocument effect_animation:oDocument around_animation:1oDocument center_icon:1oDocument
c0944820 messageActionTopicEdit oMessageAction flags:# title:0s icon_emoji_id:1l closed:2B hidden:3B
c0de1bd9 jsonObjectValue oJSONObjectValue key:s value:oJSONValue
c0e24635 messages.dhConfigNotModified omessages.DhConfig random:b
c10eb2cf inputPaymentCredentialsSaved oInputPaymentCredentials id:s tmp_password:b
c12622c4 textUnderline oRichText text:oRichText
c13d1c11 inputMediaVenue oInputMedia geo_point:oInputGeoPoint title:s address:s provider:s venue_id:s venue_type:s
c13e3c50 importedContact oImportedContact user_id:l client_id:l
c1cd5ea9 initConnection qoX flags:# api_id:i device_model:s system_version:s app_version:s system_lang_code:s lang_pack:s lang_code:s proxy:0oInputClientProxy params:1oJSONValue query:q
c1d2f1c6 messageActionNoPaidMessagesTokenUsed oMessageAction
c1e4a2b1 inputReportReasonOther oReportReason
c1e92cc5 account.savedRingtones oaccount.SavedRingtones hash:l ringtones:voDocument
c1f46103 aicompose.tonesNotModified oaicompose.Tones
c1f8e69a inputMessagesFilterMyMentions oMessagesFilter
c21b8849 inputMediaWebPage oInputMedia flags:# force_large_media:0t force_small_media:1t optional:2t url:s
c21f497e encryptedFileEmpty oEncryptedFile
c23727c9 account.passwordInputSettings oaccount.PasswordInputSettings flags:# new_algo:0oPasswordKdfAlgo new_password_hash:0b hint:0s email:1s new_secure_settings:2oSecureSecretSettings
c239d686 inputWebFileLocation oInputWebFileLocation url:s access_hash:l
c31c8f4e account.webBrowserSettingsNotModified oaccount.WebBrowserSettings
c31fc14a inputPasskeyResponseLogin oInputPasskeyResponse client_data:oDataJSON authenticator_data:b signature:b user_handle:s
c326caef inputInvoiceSlug oInputInvoice slug:s
c32bfa1a attachMenuPeerTypeBotPM oAttachMenuPeerType
c32d5b12 updateDeleteChannelMessages oUpdate channel_id:l messages:vi pts:i pts_count:i
c331e80a inputGameShortName oInputGame bot_id:oInputUser short_name:s
c3878e23 help.country ohelp.Country flags:# hidden:0t iso2:s default_name:s name:1s country_codes:vohelp.CountryCode
c387c04e stories.canSendStoryCount ostories.CanSendStoryCount count_remains:i
c3987a3a stories.albums ostories.Albums hash:l albums:voStoryAlbum
c39a2ade updateWebBrowserSettings oUpdate flags:# open_external_browser:0t display_close_button:1t
c3a12462 baseThemeClassic oBaseTheme
c3a2835f auth.loggedOut oauth.LoggedOut flags:# future_auth_token:0b
c3dffc04 chatTheme oChatTheme emoticon:s
c3f2f501 businessAwayMessageScheduleOutsideWorkHours oBusinessAwayMessageSchedule
]],
[49] = [[

c4103386 inputMediaPaidMedia oInputMedia flags:# stars_amount:l extended_media:voInputMedia payload:0s
c448415c myBoost oMyBoost flags:# slot:i peer:0oPeer date:i expires:i cooldown_until_date:1i
c45a6536 help.noAppUpdate ohelp.AppUpdate
c4870a49 updateBotStopped oUpdate user_id:l date:i stopped:B qts:i
c4b9f9bb error oError code:i text:s
c4c4dd40 channelFull oChatFull flags:# can_view_participants:3t can_set_username:6t can_set_stickers:7t hidden_prehistory:10t can_set_location:16t has_scheduled:19t can_view_stats:20t blocked:22t flags2:# can_delete_channel:32t antispam:33t participants_hidden:34t translations_disabled:35t stories_pinned_available:37t view_forum_as_messages:38t restricted_sponsored:43t can_view_revenue:44t paid_media_allowed:46t can_view_stars_revenue:47t paid_reactions_available:48t stargifts_available:51t paid_messages_available:52t has_welcome_messages:56t id:l about:s participants_count:0i admins_count:1i kicked_count:2i banned_count:2i online_count:13i read_inbox_max_id:i read_outbox_max_id:i unread_count:i chat_photo:oPhoto notify_settings:oPeerNotifySettings exported_invite:23oExportedChatInvite bot_info:voBotInfo migrated_from_chat_id:4l migrated_from_max_id:4i pinned_msg_id:5i stickerset:8oStickerSet available_min_id:9i folder_id:11i linked_chat_id:14l location:15oChannelLocation slowmode_seconds:17i slowmode_next_send_date:18i stats_dc:12i pts:i call:21oInputGroupCall ttl_period:24i pending_suggestions:25vs groupcall_default_join_as:26oPeer theme_emoticon:27s requests_pending:28i recent_requesters:28vl default_send_as:29oPeer available_reactions:30oChatReactions reactions_limit:45i stories:36oPeerStories wallpaper:39oWallPaper boosts_applied:40i boosts_unrestrict:41i emojiset:42oStickerSet bot_verification:49oBotVerification stargifts_count:50i send_paid_messages_stars:53l main_tab:54oProfileTab guard_bot_id:55l share_theme:57oShareTheme
c4e57915 inputPrivacyValueDisallowBots oInputPrivacyRule
c4e5921e inputBusinessBotRecipients oInputBusinessBotRecipients flags:# existing_chats:0t new_chats:1t contacts:2t non_contacts:3t exclude_selected:5t users:4voInputUser exclude_users:6voInputUser
c4f9186b help.getConfig qoConfig
c516d679 messageActionBotAllowed oMessageAction flags:# attach_menu:1t from_request:3t domain:0s app:2oBotApp
c517f77e channelAdminLogEventActionToggleAutotranslation oChannelAdminLogEventAction new_value:B
c5226f17 phoneCallWaiting oPhoneCall flags:# video:6t id:l access_hash:l date:i admin_id:l participant_id:l protocol:oPhoneCallProtocol receive_date:0i
c556a45d textAutoEmail oRichText text:oRichText
c5a854ec walletOnchainGiftActionOfferDecline oWalletOnchainGiftAction flags:# offer_address:s counterparty_address:0s price:1l refund_amount:l
c5adbac5 updateSimBindState oUpdate state:oaccount.SimBindState
c5b56859 inputInvoiceMessage oInputInvoice peer:oInputPeer msg_id:i
c624b16e messageActionPaymentSent oMessageAction flags:# recurring_init:2t recurring_used:3t currency:s total_amount:l invoice_slug:0s subscription_until_date:4i
c68c219a messages.getForumTopics qomessages.ForumTopics flags:# peer:oInputPeer q:0s icon_emoji_id:1l closed:2B offset_date:i offset_id:i offset_topic:i limit:i
c68d6695 messages.quickReplies omessages.QuickReplies quick_replies:voQuickReply messages:voMessage chats:voChat users:voUser
c69708d3 sponsoredPeer oSponsoredPeer flags:# random_id:b peer:oPeer sponsor_info:0s additional_info:1s
c6c1e5a7 messageEntityDiffReplace oMessageEntity offset:i length:i old_text:s
c6dc0c66 messages.featuredStickersNotModified omessages.FeaturedStickers count:i
c7345e6a jsonBool oJSONValue value:B
c776ba4e messages.channelMessages omessages.Messages flags:# inexact:1t pts:i count:i offset_id_offset:2i messages:voMessage topics:voForumTopic chats:voChat users:voUser
c7a196e2 feed.feedMessagesNotModified ofeed.FeedMessages settings:oFeedSettings
c7b57ce6 botMenuButton oBotMenuButton text:s url:s
c7edbc83 messageActionTodoAppendTasks oMessageAction list:voTodoItem
c7fb5e01 textSuperscript oRichText text:oRichText
]],
[50] = [[

c84834ce autoSaveSettings oAutoSaveSettings flags:# photos:0t videos:1t video_max_size:2l
c88b3b02 inputStickerSetPremiumGifts oInputStickerSet
c8cf05f8 messageEntityCustomEmoji oMessageEntity offset:i length:i document_id:l
c93de95c inputChatTheme oInputChatTheme emoticon:s
c957a766 updateGroupCallEncryptedMessage oUpdate call:oInputGroupCall from_id:oPeer encrypted_message:b
c982eaba cdnPublicKey oCdnPublicKey dc_id:i public_key:s
c99b1950 botAppSettings oBotAppSettings flags:# placeholder_path:0b background_color:1i background_dark_color:2i header_color:3i header_dark_color:4i
c9b0539f searchResultsCalendarPeriod oSearchResultsCalendarPeriod date:i min_msg_id:i max_msg_id:i count:i
c9b9e2b9 businessAwayMessageScheduleAlways oBusinessAwayMessageSchedule
c9dd90e9 buttonTypeDefault oButtonType
c9f06e1b requestPeerTypeChat oRequestPeerType flags:# creator:0t bot_participant:5t has_username:3B forum:4B user_admin_rights:1oChatAdminRights bot_admin_rights:2oChatAdminRights
ca461b5d peerLocated oPeerLocated peer:oPeer expires:i distance:i
ca57b6f6 inputSimBindDiagnosticEvent oInputSimBindDiagnosticEvent flags:# sim_present:11t sim_changed:12t event_id:s correlation_id:14s trigger:s network:s client_date:i subscriptions:0voInputSimBindDiagnosticSubscription active_subscription_count:1i background_seconds:2i check_duration_ms:3i reason:4s ui_event:5s local_bound_subscription_id:6i code_entry:7s retriever_result:8s retriever_error:15s cached_state_age_seconds:9i last_server_outcome:10s sim:13oInputSimInfo
ca5cab89 messageMediaVideoStream oMessageMedia flags:# rtmp_stream:0t call:oInputGroupCall
cacb6ae2 inputPeerNotifySettings oInputPeerNotifySettings flags:# show_previews:0B silent:1B mute_until:2i sound:3oNotificationSound stories_muted:6B stories_hide_sender:7B stories_sound:8oNotificationSound
cad181f6 langPackString oLangPackString key:s value:s
cad5452d mediaAreaGeoPoint oMediaArea flags:# coordinates:oMediaAreaCoordinates geo:oGeoPoint address:0oGeoPointAddress
cae1aadf storage.fileGif ostorage.FileType
cae47523 auth.resendCode qoauth.SentCode flags:# phone_number:s phone_code_hash:s reason:0s
cae68768 stories.peerStories ostories.PeerStories stories:oPeerStories chats:voChat users:voUser
cb296bf8 labeledPrice oLabeledPrice label:s amount:l
cb2ac766 channelAdminLogEventActionToggleNoForwards oChannelAdminLogEventAction new_value:B
cb43acde statsAbsValueAndPrev oStatsAbsValueAndPrev current:d previous:d
cb6ff828 savedReactionTag oSavedReactionTag flags:# reaction:oReaction title:0s count:i
cba9a52f todoItem oTodoItem id:i title:oTextWithEntities
cbc7ee28 inputSecureFileLocation oInputFileLocation id:l access_hash:l
cbce2fe0 statsPercentValue oStatsPercentValue part:d total:d
cbe31e26 secureValueTypeAddress oSecureValueType
]],
[51] = [[

cc02aa6d messageActionBoostApply oMessageAction boosts:i
cc104937 channels.readHistory qB channel:oInputChannel max_id:i
cc1a241e config oConfig flags:# default_p2p_contacts:3t preload_featured_stickers:4t revoke_pm_inbox:6t blocked_mode:8t force_try_ipv6:14t fpnv_allowed:17t date:i expires:i test_mode:B this_dc:i dc_options:voDcOption dc_txt_domain_name:s chat_size_max:i megagroup_size_max:i forwarded_count_max:i online_update_period_ms:i offline_blur_timeout_ms:i offline_idle_timeout_ms:i online_cloud_timeout_ms:i notify_cloud_delay_ms:i notify_default_delay_ms:i push_chat_period_ms:i push_chat_limit:i edit_time_limit:i revoke_time_limit:i revoke_pm_time_limit:i rating_e_decay:i stickers_recent_limit:i channels_read_media_period:i tmp_sessions:0i call_receive_timeout_ms:i call_ring_timeout_ms:i call_connect_timeout_ms:i call_packet_timeout_ms:i me_url_prefix:s autoupdate_url_prefix:7s gif_search_username:9s venue_search_username:10s img_search_username:11s static_maps_provider:12s caption_length_max:i message_length_max:i webfile_dc_id:i suggested_lang_code:2s lang_pack_version:2i base_lang_pack_version:2i reactions_default:15oReaction autologin_token:16s
cc4d9ecc businessAwayMessageScheduleCustom oBusinessAwayMessageSchedule start_date:i end_date:i
cc7c5c89 messageActionTodoCompletions oMessageAction completed:vi incompleted:vi
ccbbce30 help.appUpdate ohelp.AppUpdate flags:# can_not_skip:0t id:i version:s text:s entities:voMessageEntity document:1oDocument url:2s sticker:3oDocument
cd24cf44 textMention oRichText text:oRichText
cd77d957 channelMessagesFilter oChannelMessagesFilter flags:# exclude_new_messages:1t ranges:voMessageRange
cdbbcebb messages.allStickers omessages.AllStickers hash:l sets:voStickerSet
cdc27a1f paymentSavedCredentialsCard oPaymentSavedCredentials id:s title:s
cdc3858c account.wallPapers oaccount.WallPapers hash:l wallpapers:voWallPaper
cdd4093d updateBotGuestChatQuery oUpdate flags:# query_id:l message:oMessage reference_messages:0voMessage qts:i
ce0d37b0 pageBlockAnchor oPageBlock name:s
ceaa3ea1 messageMediaGiveawayResults oMessageMedia flags:# only_new_subscribers:0t refunded:2t channel_id:l additional_peers_count:3i launch_msg_id:i winners_count:i unclaimed_count:i winners:vl months:4i stars:5l prize_description:1s until_date:i
cef7e7a8 starGiftAttributeRarityLegendary oStarGiftAttributeRarity
cf6f6db8 webPageAttributeUniqueStarGift oWebPageAttribute gift:oStarGift
cfb9d957 messages.transcribedAudio omessages.TranscribedAudio flags:# pending:0t transcription_id:l text:s trial_remains_num:1i trial_remains_until_date:1i
cfc9e002 mediaAreaCoordinates oMediaAreaCoordinates flags:# x:d y:d w:d h:d rotation:d radius:0d
cfcd0f13 storyReactionPublicRepost oStoryReaction peer_id:oPeer story:oStoryItem
cff63ea9 aiComposeTone oAiComposeTone flags:# creator:0t id:l access_hash:l slug:s title:s emoji_id:1l prompt:4s installs_count:2i author_id:3l example_english:5oAiComposeToneExample
]],
[52] = [[

d072acb4 restrictionReason oRestrictionReason platform:s reason:s text:s
d087663a updateChatParticipant oUpdate flags:# chat_id:l date:i actor_id:l user_id:l prev_participant:0oChatParticipant new_participant:1oChatParticipant invite:2oExportedChatInvite qts:i
d08ce645 account.emojiStatusesNotModified oaccount.EmojiStatuses
d0e482b2 phone.groupCallStreamChannels ophone.GroupCallStreamChannels channels:voGroupCallStreamChannel
d1219bdd inputPrivacyKeyAddedByPhone oInputPrivacyKey
d1451883 payments.validatedRequestedInfo opayments.ValidatedRequestedInfo flags:# id:0s shipping_options:1voShippingOption
d1747044 messages.dialogsSlice omessages.Dialogs flags:# count:i topics:0voForumTopic dialogs:voDialog messages:voMessage chats:voChat users:voUser
d18b4d16 auth.checkPassword qoauth.Authorization password:oInputCheckPasswordSRP
d19ae46d privacyKeyPhoneNumber oPrivacyKey
d1d34a26 sendMessageUploadPhotoAction oSendMessageAction progress:i
d1e42e24 onrampSession oOnrampSession provider:s session_id:s url:s expires_date:i
d1ed9a5b messages.availableEffectsNotModified omessages.AvailableEffects
d1ee8199 updateWalletTonConnectPendingDisconnect oUpdate session_ids:vl
d27ff082 inputCheckPasswordSRP oInputCheckPasswordSRP srp_id:l A:b M1:b
d29a27f4 updateChannelMessageForwards oUpdate channel_id:l id:i forwards:i
d29de13d updates.channelDifference oupdates.ChannelDifference flags:# final:0t pts:i timeout:1i topics:2voForumTopic new_messages:voMessage other_updates:voUpdate chats:voChat users:voUser
d30d78d4 messages.sendReaction qoUpdates flags:# big:1t add_to_recent:2t peer:oInputPeer msg_id:i reaction:0voReaction
d31bc45d starGiftActiveAuctionState oStarGiftActiveAuctionState gift:oStarGift state:oStarGiftAuctionState user_state:oStarGiftAuctionUserState
d33f43f3 inputMediaGame oInputMedia id:oInputGame
d3656499 profileTabLinks oProfileTab
d3bc4b7a userEmpty oUser id:l
d3f924eb messages.stickerSetNotModified omessages.StickerSet
]],
[53] = [[

d45ab096 passwordKdfAlgoUnknown oPasswordKdfAlgo
d4ea706d walletTransactionPeerUser oWalletTransactionPeer flags:# user_id:l address:s domain:0s
d52f73f7 sendMessageRecordAudioAction oSendMessageAction
d5676710 channelAdminLogEventActionParticipantToggleAdmin oChannelAdminLogEventAction prev_participant:oChannelParticipant new_participant:oChannelParticipant
d5a41724 updateMessageExtendedMedia oUpdate peer:oPeer msg_id:i extended_media:voMessageExtendedMedia
d5b3b9f9 emojiKeyword oEmojiKeyword keyword:s emoticons:vs
d5e58274 payments.checkCanSendGiftResultFail opayments.CheckCanSendGiftResult reason:oTextWithEntities
d5f0ad91 channelParticipantBanned oChannelParticipant flags:# left:0t peer:oPeer kicked_by:l date:i banned_rights:oChatBannedRights rank:2s
d612e8ef notifyBroadcasts oNotifyPeer
d61ad6ee auth.codeTypeMissedCall oauth.CodeType
d62ff46a requestedPeerUser oRequestedPeer flags:# user_id:l first_name:0s last_name:0s username:1s photo:2oPhoto
d64c522b updateMessagePoll oUpdate flags:# peer:1oPeer msg_id:1i top_msg_id:2i poll_id:l poll:0oPoll results:oPollResults
d65a11cc inputPrivacyKeyBirthday oInputPrivacyKey
d66b66c9 inputPrivacyValueDisallowAll oInputPrivacyRule
d6b19546 updateReadChannelDiscussionInbox oUpdate flags:# channel_id:l top_msg_id:i read_max_id:i broadcast_id:0l broadcast_post:0i
d6e3b813 joinChatBotResultWebView oJoinChatBotResult url:s
d7584c87 statsGroupTopAdmin oStatsGroupTopAdmin user_id:l deleted:i kicked:i banned:i
d766c50a inlineQueryPeerTypeChat oInlineQueryPeerType
d7ca61a2 updateChatParticipantAdmin oUpdate chat_id:l user_id:l is_admin:B version:i
d7e78225 inputBotInlineMessageMediaInvoice oInputBotInlineMessage flags:# title:s description:s photo:0oInputWebDocument invoice:oInvoice payload:b provider:s provider_data:oDataJSON reply_markup:2oReplyMarkup
]],
[54] = [[

d80da15d starsTransactionPeer oStarsTransactionPeer peer:oPeer
d8214d41 photoPathSize oPhotoSize type:s bytes:b
d8326f0d updateGroupCallMessage oUpdate call:oInputGroupCall message:oGroupCallMessage
d83466f3 inputPhotoLegacyFileLocation oInputFileLocation id:l access_hash:l file_reference:b volume_id:l local_id:i secret:l
d8411139 payments.paymentVerificationNeeded opayments.PaymentResult url:s
d8aa840f inputGroupCall oInputGroupCall id:l access_hash:l
d90d8dfe attachMenuBot oAttachMenuBot flags:# inactive:0t has_settings:1t request_write_access:2t show_in_attach_menu:3t show_in_side_menu:4t side_menu_disclaimer_needed:5t bot_id:l short_name:s peer_types:3voAttachMenuPeerType icons:voAttachMenuBotIcon
d912a59c textItalic oRichText text:oRichText
d92c2285 speakingInGroupCallAction oSendMessageAction
d9565c39 auth.sentCodeTypeFragmentSms oauth.SentCodeType url:s length:i
d95c6154 messageActionSecureValuesSent oMessageAction types:voSecureValueType
d9ab0f54 messages.getCustomEmojiDocuments qvoDocument document_id:vl
da2ad647 messages.emojiGameOutcome omessages.EmojiGameOutcome seed:b stake_ton_amount:l ton_amount:l
da858ed0 walletOnchainGiftActionOfferExpire oWalletOnchainGiftAction flags:# offer_address:s counterparty_address:0s price:1l refund_amount:l
da9b0d0d invokeWithLayer qoX layer:i query:q
dabab2ef inputInvoicePremiumGiftStars oInputInvoice flags:# user_id:oInputUser months:i message:0oTextWithEntities
dabbf83a payments.paymentReceiptStars opayments.PaymentReceipt flags:# date:i bot_id:l title:s description:s photo:2oWebDocument invoice:oInvoice currency:s total_amount:l transaction_id:s users:voUser
dacb836a inputRichMessageHTML oInputRichMessage flags:# rtl:0t noautolink:1t html:s files:2voInputRichFile
db20b188 pageBlockDivider oPageBlock
db21d0a7 inputSecureValue oInputSecureValue flags:# type:oSecureValueType data:0oSecureData front_side:1oInputSecureFile reverse_side:2oInputSecureFile selfie:3oInputSecureFile translation:6voInputSecureFile files:4voInputSecureFile plain_data:5oSecurePlainData
db33dad0 payments.starGiftActiveAuctionsNotModified opayments.StarGiftActiveAuctions
db64fd34 account.tmpPassword oaccount.TmpPassword tmp_password:b valid_until:i
db909ec2 emailVerificationGoogle oEmailVerification token:s
db9d897d botCommandScopePeer oBotCommandScope peer:oInputPeer
db9e70d2 inputPrivacyKeyPhoneP2P oInputPrivacyKey
db9f9140 channelAdminLogEventActionDiscardGroupCall oChannelAdminLogEventAction call:oInputGroupCall
dbbe6c6a pageBlockHeading5 oPageBlock text:oRichText
dbce6389 starGiftAttributeRarityUncommon oStarGiftAttributeRarity
dbd4feed inputReportReasonGeoIrrelevant oReportReason
dbda9246 sendMessageHistoryImportAction oSendMessageAction progress:i
]],
[55] = [[

dc3d824f textEmpty oRichText
dc58f31e updateStarGiftAuctionUserState oUpdate gift_id:l user_state:oStarGiftAuctionUserState
dc6cfcf0 paidReactionPrivacyPeer oPaidReactionPrivacy peer:oInputPeer
dc7b1140 messageEntityMentionName oMessageEntity offset:i length:i user_id:l
dc8b44cf smsjobs.eligibleToJoin osmsjobs.EligibilityToJoin terms_url:s monthly_sent_sms:i
dcb118b7 groupCallParticipantVideoSourceGroup oGroupCallParticipantVideoSourceGroup semantics:s sources:vi
dd0c66f2 starRefProgram oStarRefProgram flags:# bot_id:l commission_permille:i duration_months:0i end_date:1i daily_revenue_per_user:2oStarsAmount
dd18782e help.appConfig ohelp.AppConfig hash:i config:oJSONValue
dd1fbf93 bots.accessSettings obots.AccessSettings flags:# restricted:0t add_users:1voUser
dd27bee9 ephemeralMessage oEphemeralMessage flags:# out:0t welcome_template:5t invert_media:7t noforwards:12t id:i from_id:oPeer peer_id:9oPeer receiver_id:l top_msg_id:1i date:i message:s entities:2voMessageEntity media:3oMessageMedia reply_markup:4oReplyMarkup reply_to:6oMessageReplyHeader rich_message:8oRichMessage chat_instance:10l anchor_msg_id:11i
dd6a8f48 sendMessageGamePlayAction oSendMessageAction
ddb5ab75 messageReplyHeader oMessageReplyHeader flags:# reply_to_scheduled:2t forum_topic:3t quote:9t reply_to_ephemeral:13t reply_to_msg_id:4i reply_to_peer_id:0oPeer reply_from:5oMessageFwdHeader reply_media:8oMessageMedia reply_to_top_id:1i quote_text:6s quote_entities:7voMessageEntity quote_offset:10i todo_item_id:11i poll_option:12b quote_rich:14voRichText
dde8a54c inputPeerUser oInputPeer user_id:l access_hash:l
ddf10c3b messageMediaWebPage oMessageMedia flags:# force_large_media:0t force_small_media:1t manual:3t safe:4t webpage:oWebPage
de266ef5 contacts.topPeersNotModified ocontacts.TopPeers
de33b094 videoSize oVideoSize flags:# type:s w:i h:i size:i video_start_ts:0d
de3f3c79 channelParticipantsRecent oChannelParticipantsFilter
de4c5d93 geoPointAddress oGeoPointAddress flags:# country_iso2:s state:0s city:1s street:2s
de5a0dd6 textEmail oRichText text:oRichText email:s
de9eed1d stories.storyViews ostories.StoryViews views:voStoryViews users:voUser
def143d0 updatePinnedForumTopics oUpdate flags:# peer:oPeer order:0vi
df3d36f9 buttonTypeRequestPhone oButtonType
df5ac00c auth.firebasePnvIntent oauth.FirebasePnvIntent nonce:s digital_credential_payload:s
dfb80317 channels.channelParticipant ochannels.ChannelParticipant participant:oChannelParticipant chats:voChat users:voUser
dfdaabe1 inputFileLocation oInputFileLocation volume_id:l local_id:i secret:l file_reference:b
]],
[56] = [[

e011e1c4 account.chatThemesNotModified oaccount.ChatThemes
e021f2f6 messages.botResults omessages.BotResults flags:# gallery:0t query_id:l next_offset:1s switch_pm:2oInlineBotSwitchPM switch_webview:3oInlineBotWebView results:voBotInlineResult cache_time:i users:voUser
e04b5ceb channelParticipantsMentions oChannelParticipantsFilter flags:# q:0s top_msg_id:1i
e062db83 inputMessagesFilterContacts oMessagesFilter
e0804116 wallPaperNoFile oWallPaper id:l flags:# default:1t dark:4t settings:2oWallPaperSettings
e095c1a0 phoneCallDiscardReasonDisconnect oPhoneCallDiscardReason
e0b0bc2e photoStrippedSize oPhotoSize type:s bytes:b
e0bff26c starGiftAttributeOriginalDetails oStarGiftAttribute flags:# sender_id:0oPeer recipient_id:oPeer date:i message:1oTextWithEntities
e0c0c5e5 pageTableRow oPageTableRow cells:voPageTableCell
e1037f92 messageActionChatMigrateTo oMessageAction channel_id:l
e1664194 contacts.blockedSlice ocontacts.Blocked count:i blocked:voPeerBlocked chats:voChat users:voUser
e16b5ce1 account.passkeyRegistrationOptions oaccount.PasskeyRegistrationOptions options:oDataJSON
e1732341 inputPrivacyKeyStarGiftsAutoSave oInputPrivacyKey
e175e66f payments.giveawayInfoResults opayments.GiveawayInfo flags:# winner:0t refunded:1t start_date:i gift_code_slug:3s stars_prize:4l finish_date:i winners_count:i activated_count:2i
e188503b messageActionChangeCreator oMessageAction new_creator_id:l
e1bb0d61 account.emailVerifiedLogin oaccount.EmailVerified email:s sent_code:oauth.SentCode
e1f867b8 chatParticipantCreator oChatParticipant flags:# user_id:l rank:0s
e2037789 auth.passkeyLoginOptions oauth.PasskeyLoginOptions options:oDataJSON
e216eb63 messageMediaPhoto oMessageMedia flags:# spoiler:3t live_photo:4t photo:0oPhoto ttl_seconds:2i video:4oDocument
e2de7737 stories.foundStories ostories.FoundStories flags:# count:i stories:voFoundStory next_offset:0s chats:voChat users:voUser
e317af7e updatesTooLong oUpdates
e31c34d8 channelAdminLogEventActionParticipantInvite oChannelAdminLogEventAction participant:oChannelParticipant
e32f3d77 updateChatParticipantDelete oUpdate chat_id:l user_id:l version:i
e3309f7f help.termsOfServiceUpdateEmpty ohelp.TermsOfServiceUpdate expires:i
e3779861 account.resetPasswordFailedWait oaccount.ResetPasswordResult retry_date:i
e3878aa4 users.savedMusicNotModified ousers.SavedMusic count:i
e39460a9 inputCollectibleUsername oInputCollectible username:s
e3af4434 inputMediaPhoto oInputMedia flags:# spoiler:1t live_photo:2t id:oInputPhoto ttl_seconds:0i video:2oInputDocument
]],
[57] = [[

e40370a3 updateEditMessage oUpdate message:oMessage pts:i pts_count:i
e4621141 privacyValueDisallowUsers oPrivacyRule users:vl
e470bcfd messages.getPeerDialogs qomessages.PeerDialogs peers:voInputDialogPeer
e477092e profileTabVoice oProfileTab
e4c123d6 inputGeoPointEmpty oInputGeoPoint
e4c449fc inputRichMessage oInputRichMessage flags:# rtl:0t noautolink:1t blocks:voPageBlock photos:2voInputPhoto documents:3voInputDocument users:4voInputUser
e4e88011 pageBlockList oPageBlock items:voPageListItem
e509b17b messageActionBotInvite oMessageAction inviter_id:l
e50fd20e walletOnchainGiftActionOfferCreate oWalletOnchainGiftAction flags:# offer_address:s counterparty_address:0s price:l amount:l service_fee:l expires_at:1i
e511996d updateFavedStickers oUpdate
e519abab businessGreetingMessage oBusinessGreetingMessage shortcut_id:i recipients:oBusinessRecipients no_activity_days:i
e537ced6 secureValueErrorSelfie oSecureValueError type:oSecureValueType file_hash:b text:s
e56dbf05 dialogPeer oDialogPeer peer:oPeer
e581e4e9 requirementToContactPremium oRequirementToContact
e595186e walletTransactionPeerOnramp oWalletTransactionPeer flags:# address:s domain:0s provider_name:s
e5bbfe1a inputMediaPhotoExternal oInputMedia flags:# spoiler:1t url:s ttl_seconds:0i
e5bdf8de updateUserStatus oUpdate user_id:l status:oUserStatus
e5bfffcd auth.exportAuthorization qoauth.ExportedAuthorization dc_id:i
e5d7d19c messages.chatFull omessages.ChatFull full_chat:oChatFull chats:voChat users:voUser
e630b979 inputWallPaper oInputWallPaper id:l access_hash:l
e63fadeb channels.exportMessageLink qoExportedMessageLink flags:# grouped:0t thread:1t channel:oInputChannel id:i
e64429c0 channelAdminLogEventActionParticipantUnmute oChannelAdminLogEventAction participant:oGroupCallParticipant
e66fbf7b inputMediaDice oInputMedia emoticon:s
e67f520e inputStickerSetDice oInputStickerSet emoticon:s
e6a1eeb8 smsJob oSmsJob job_id:s phone_number:s text:s
e6d0ef01 wallet.secretPhraseParts owallet.SecretPhraseParts token:s dcs:vi
e6d83d7e channelAdminLogEventActionParticipantToggleBan oChannelAdminLogEventAction prev_participant:oChannelParticipant new_participant:oChannelParticipant
e6dfb825 channelAdminLogEventActionChangeTitle oChannelAdminLogEventAction prev_value:s new_value:s
e7026d0d inputMessagesFilterGeo oMessagesFilter
e7058e7f postInteractionCountersMessage oPostInteractionCounters msg_id:i views:i forwards:i reactions:i
e7e82e12 pendingSuggestion oPendingSuggestion suggestion:s title:oTextWithEntities description:oTextWithEntities url:s
e7ff068a emojiStatus oEmojiStatus flags:# document_id:l until:0i
]],
[58] = [[

e8025ca2 messages.savedGifsNotModified omessages.SavedGifs
e844ebff messages.searchCounter omessages.SearchCounter flags:# inexact:1t filter:oMessagesFilter count:i
e8625e92 inputInvoiceStarGift oInputInvoice flags:# hide_name:0t include_upgrade:2t peer:oInputPeer gift_id:l message:1oTextWithEntities
e86602c3 messages.allStickersNotModified omessages.AllStickers
e87acbc0 foundStory oFoundStory peer:oPeer story:oStoryItem
e89c45b2 webPage oWebPage flags:# has_large_media:13t video_cover_photo:14t id:l url:s display_url:s hash:i type:0s site_name:1s title:2s description:3s photo:4oPhoto embed_url:5s embed_type:5s embed_width:6i embed_height:6i duration:7i author:8s document:9oDocument cached_page:10oPage attributes:12voWebPageAttribute
e8a40bd9 secureValueErrorData oSecureValueError type:oSecureValueType data_hash:b field:s text:s
e8a775b0 bots.botInfo obots.BotInfo name:s about:s description:s
e8c61aa8 updateBotProfileWidgetData oUpdate bot_id:l chat_data:s
e8fd8014 peerBlocked oPeerBlocked peer_id:oPeer date:i
e90ebb59 channelAdminLogEventActionExportedInviteEdit oChannelAdminLogEventAction prev_invite:oExportedChatInvite new_invite:oExportedChatInvite
e926d63e account.resetPasswordOk oaccount.ResetPasswordResult
e92fd902 starsTransactionPeerFragment oStarsTransactionPeer
e94f0f86 inputPrivacyValueDisallowChatParticipants oInputPrivacyRule chats:vl
e9763aec sendMessageUploadVideoAction oSendMessageAction progress:i
e9b0c658 inputInvoiceStarGiftResale oInputInvoice flags:# ton:0t show_name:2t slug:s to_id:oInputPeer message:1oTextWithEntities
e9baa668 folderPeer oFolderPeer peer:oPeer folder_id:i
e9e82c18 channelAdminLogEventActionUpdatePinned oChannelAdminLogEventAction message:oMessage
e9effc7d account.resetPasswordRequestedWait oaccount.ResetPasswordResult until_date:i
ea02c27e paymentCharge oPaymentCharge id:s provider_charge_id:s
ea02ec33 secureValueTypeTemporaryRegistration oSecureValueType
ea107ae4 channelAdminLogEventsFilter oChannelAdminLogEventsFilter flags:# join:0t leave:1t invite:2t ban:3t unban:4t kick:5t unkick:6t promote:7t demote:8t info:9t settings:10t pinned:11t edit:12t delete:13t group_call:14t invites:15t send:16t forums:17t sub_extend:18t edit_rank:19t
ea2c31d3 messageActionStarGift oMessageAction flags:# name_hidden:0t saved:2t converted:3t upgraded:5t refunded:9t can_upgrade:10t prepaid_upgrade:13t upgrade_separate:16t auction_acquired:17t gift:oStarGift message:1oTextWithEntities convert_stars:4l upgrade_msg_id:5i upgrade_stars:8l from_id:11oPeer peer:12oPeer saved_id:12l prepaid_upgrade_hash:14s gift_msg_id:15i to_id:18oPeer gift_num:19i
ea32b4b1 contacts.sponsoredPeersEmpty ocontacts.SponsoredPeers
ea3948e9 messageActionChannelMigrateFrom oMessageAction title:s chat_id:l
ea8fc40d inputMessageReadMetric oInputMessageReadMetric msg_id:i view_id:l time_in_view_ms:i active_time_in_view_ms:i height_to_viewport_ratio_permille:i seen_range_ratio_permille:i flags:# recommendation_id:0l recommendation_rank:1i recommendation_role:2s surface:3s event_time:4i
eae87e42 contacts.contacts ocontacts.Contacts contacts:voContact saved_count:i users:voUser
eafc32bc chatReactionsNone oChatReactions
eafdf716 messages.reactions omessages.Reactions hash:l reactions:voReaction
eb032884 contacts.sponsoredPeers ocontacts.SponsoredPeers peers:voSponsoredPeer chats:voChat users:voUser
eb49081d recentMeUrlChatInvite oRecentMeUrl url:s chat_invite:oChatInvite
eb50adf5 messages.botApp omessages.BotApp flags:# inactive:0t request_write_access:1t has_settings:2t app:oBotApp
eb983f8f payments.checkedGiftCode opayments.CheckedGiftCode flags:# via_giveaway:2t from_id:4oPeer giveaway_msg_id:3i to_id:0l date:i days:i used_date:1i chats:voChat users:voUser
ebbca3cb messageActionChatJoinedByRequest oMessageAction
ebbccfce inputFeedPostText oInputFeedPost text:oTextWithEntities
ebe07752 updatePeerBlocked oUpdate flags:# blocked:0t blocked_my_stories_from:1t peer_id:oPeer
ebe46819 updateServiceNotification oUpdate flags:# popup:0t invert_media:2t inbox_date:1i type:s message:s media:oMessageMedia entities:voMessageEntity
ebece66d shareThemeGift oShareTheme stargift:oStarGift
]],
[59] = [[

ec05b097 updateAutoSaveSettings oUpdate
ec43a2d1 account.businessChatLinks oaccount.BusinessChatLinks links:voBusinessChatLink chats:voChat users:voUser
ec82e140 phone.phoneCall ophone.PhoneCall phone_call:oPhoneCall users:voUser
eca4f8d4 inlineButtonTypeUrl oInlineButtonType url:s
ecb62fa0 feed.interestCategories ofeed.InterestCategories categories:vofeed.InterestCategory selected:vi
ece9814b privacyValueAllowPremium oPrivacyRule
ed107ab7 chatInvitePublicJoinRequests oExportedChatInvite
ed18c118 encryptedMessage oEncryptedMessage random_id:l chat_id:i date:i bytes:b file:oEncryptedFile
ed1ecdb0 secureValueHash oSecureValueHash type:oSecureValueType hash:b
ed56c9fc account.webAuthorizations oaccount.WebAuthorizations authorizations:voWebAuthorization users:voUser
ed6a8504 textSubscript oRichText text:oRichText
ed85eab5 updatePinnedMessages oUpdate flags:# pinned:0t peer:oPeer messages:vi pts:i pts_count:i
ed8af74d channels.adminLogResults ochannels.AdminLogResults events:voChannelAdminLogEvent chats:voChat users:voUser
edb93949 userStatusOnline oUserStatus expires:i
edcdc05b topPeer oTopPeer peer:oPeer rating:d
edd4882a updates.getState qoupdates.State
edf3add0 publicForwardStory oPublicForward peer:oPeer story:oStoryItem
edfc111e updateDraftMessage oUpdate flags:# peer:oPeer top_msg_id:0i saved_peer_id:1oPeer draft:oDraftMessage
ee3b272a updatePrivacy oUpdate key:oPrivacyKey rules:voPrivacyRule
ee430c85 groupCallDonor oGroupCallDonor flags:# top:0t my:1t peer_id:3oPeer stars:l
ee479c64 messageExtendedMedia oMessageExtendedMedia media:oMessageMedia
ee7a1596 messageActionSuggestedPostApproval oMessageAction flags:# rejected:0t balance_too_low:1t reject_comment:2s schedule_date:3i price:4oStarsAmount
ee8c1e86 inputChannelEmpty oInputChannel
eea8e46e upload.cdnFileReuploadNeeded oupload.CdnFile request_token:b
eeca5ce3 langPackLanguage oLangPackLanguage flags:# official:0t rtl:2t beta:3t name:s native_name:s lang_code:s base_lang_code:1s plural_code:s strings_count:i translated_count:i translations_url:s
ef156a5c businessAwayMessage oBusinessAwayMessage flags:# offline_only:0t shortcut_id:i schedule:oBusinessAwayMessageSchedule recipients:oBusinessRecipients
ef1751b5 pageBlockChannel oPageBlock channel:oChat
ef7ff916 stats.megagroupStats ostats.MegagroupStats period:oStatsDateRangeDays members:oStatsAbsValueAndPrev messages:oStatsAbsValueAndPrev viewers:oStatsAbsValueAndPrev posters:oStatsAbsValueAndPrev growth_graph:oStatsGraph members_graph:oStatsGraph new_members_by_source_graph:oStatsGraph languages_graph:oStatsGraph messages_graph:oStatsGraph actions_graph:oStatsGraph top_hours_graph:oStatsGraph weekdays_graph:oStatsGraph top_posters:voStatsGroupTopPoster top_admins:voStatsGroupTopAdmin top_inviters:voStatsGroupTopInviter users:voUser
ef8d3e6c messages.affectedFoundMessages omessages.AffectedFoundMessages pts:i pts_count:i offset:i messages:vi
efb2b617 groupCall oGroupCall flags:# join_muted:1t can_change_join_muted:2t join_date_asc:6t schedule_start_subscribed:8t can_start_video:9t record_video_active:11t rtmp_stream:12t listeners_hidden:13t conference:14t creator:15t messages_enabled:17t can_change_messages_enabled:18t min:19t id:l access_hash:l participants_count:i title:3s stream_dc_id:4i record_start_date:5i schedule_date:7i unmuted_video_count:10i unmuted_video_limit:i version:i invite_link:16s send_paid_messages_stars:20l default_send_as:21oPeer
]],
[60] = [[

f0173fe9 channels.channelParticipantsNotModified ochannels.ChannelParticipants
f041e250 chatOnlines oChatOnlines onlines:i
f04fb3a9 channelAdminLogEventActionChangeUsernames oChannelAdminLogEventAction prev_value:vs new_value:vs
f06fe208 channelAdminLogEventActionEditTopic oChannelAdminLogEventAction prev_topic:oForumTopic new_topic:oForumTopic
f08d516b starGiftAttributeRarityRare oStarGiftAttributeRarity
f0e3e596 messages.dialogsNotModified omessages.Dialogs count:i
f0e4e0b6 reportResultChooseOption oReportResult title:s options:voMessageReportOption
f101aa7f inputSavedStarGiftChat oInputSavedStarGift peer:oInputPeer saved_id:l
f10ece2f chatlists.chatlistInvite ochatlists.ChatlistInvite flags:# title_noanimate:1t title:oTextWithEntities emoticon:0s peers:voPeer chats:voChat users:voUser
f12bb6e1 pageBlockSubheader oPageBlock text:oRichText
f13bbcd7 bots.requestedButton obots.RequestedButton webapp_req_id:s
f141b5e1 inputEncryptedChat oInputEncryptedChat chat_id:i access_hash:l
f146d31f attachMenuPeerTypePM oAttachMenuPeerType
f16269d4 updateSmsJob oUpdate job_id:s
f1749a22 messages.stickersNotModified omessages.Stickers
f18cda44 upload.fileCdnRedirect oupload.File dc_id:i file_token:b encryption_key:b encryption_iv:b file_hashes:voFileHash
f1ccaaac messageEntityBlockquote oMessageEntity flags:# collapsed:0t offset:i length:i
f1d628ec aiComposeToneExample oAiComposeToneExample from:oTextWithEntities to:oTextWithEntities
f1d88a5c attachMenuBotsNotModified oAttachMenuBots
f21158c6 inputUser oInputUser user_id:l access_hash:l
f226ac08 updateChannelMessageViews oUpdate channel_id:l id:i views:i
f259a80b pageBlockEmbedPost oPageBlock url:s webpage_id:l author_photo_id:l author:s date:i blocks:voPageBlock caption:oPageCaption
f2a71983 updateDeleteScheduledMessages oUpdate flags:# peer:oPeer messages:vi sent_messages:0vi
f2ebdb4e updateGroupCallParticipants oUpdate call:oInputGroupCall participants:voGroupCallParticipant version:i
f2ecef23 chatAdminWithInvites oChatAdminWithInvites admin_id:l invites_count:i revoked_invites_count:i
f3010cba wallet.cardSticker owallet.CardSticker coordinates:oMediaAreaCoordinates nft:owallet.NftItem
f351d7ab sendMessageUploadAudioAction oSendMessageAction progress:i
f35aec28 inputChannel oInputChannel channel_id:l access_hash:l
f385c1f6 langPackDifference oLangPackDifference lang_code:s from_version:i version:i strings:voLangPackString
f39b035c fileHash oFileHash offset:l limit:i hash:b
f3a9244a inputMediaStakeDice oInputMedia game_hash:s ton_amount:l client_seed:b
f3ae2eed help.userInfoEmpty ohelp.UserInfo
f3e0da33 inputChatlistDialogFilter oInputChatlist filter_id:i
f3f25f76 messageActionContactSignUp oMessageAction
]],
[61] = [[

f41eb622 account.themesNotModified oaccount.Themes
f450f59b auth.sentCodeTypeEmailCode oauth.SentCodeType flags:# apple_signin_allowed:0t google_signin_allowed:1t email_pattern:s length:i reset_available_period:3i reset_pending_date:4i
f46fe924 inputWebFileAudioAlbumThumbLocation oInputWebFileLocation flags:# small:2t document:0oInputDocument title:1s performer:1s
f4729499 walletTransactionPeerTelegramGift oWalletTransactionPeer flags:# own_profile:0t
f47751b6 phone.groupParticipants ophone.GroupParticipants count:i participants:voGroupCallParticipant next_offset:s chats:voChat users:voUser version:i
f496b0c6 channels.sendAsPeers ochannels.SendAsPeers peers:voSendAsPeer chats:voChat users:voUser
f4997e42 inputInvoiceBusinessBotTransferStars oInputInvoice bot:oInputUser stars:l
f4d60e48 walletOnchainGiftActionOfferAccept oWalletOnchainGiftAction flags:# buyer:0t offer_address:s counterparty_address:s price:l service_fee:l
f5235d55 inputEncryptedFileLocation oInputFileLocation id:l access_hash:l
f52ff27f inputFile oInputFile id:l parts:i name:s md5_checksum:s
f53da717 updateNewQuickReply oUpdate quick_reply:oQuickReply
f568028a bankCardOpenUrl oBankCardOpenUrl url:s name:s
f5890df1 inputThemeSlug oInputTheme slug:s
f597a3f0 inputBotInlineMessageWidget oInputBotInlineMessage flags:# allow_queries:0t shared_widget:1t invert_media:6t width:i height:i html:s public_data:2s chat_data:3s reply_markup:4oReplyMarkup message:s entities:5voMessageEntity
f5ddd6e7 inputReportReasonFake oReportReason
f6a548d3 messageMediaInvoice oMessageMedia flags:# shipping_address_requested:1t test:3t title:s description:s photo:0oWebDocument receipt_msg_id:2i currency:s total_amount:l start_param:s extended_media:4oMessageExtendedMedia
f6a5f82f privacyValueDisallowBots oPrivacyRule
f72e0ed9 botVerification oBotVerification bot_id:l icon:l description:oTextWithEntities
f731a9f4 messages.readDiscussion qB peer:oInputPeer msg_id:i read_max_id:i
f7444763 jsonArray oJSONValue value:voJSONValue
f74e932b updateReadStories oUpdate peer:oPeer max_id:i
f78a0973 dialogCommunity oDialog flags:# pinned:2t community_id:l notify_settings:oPeerNotifySettings
f7c1b13f inputUserSelf oInputUser
f7e8d89b privacyValueAllowCloseFriends oPrivacyRule
]],
[62] = [[

f8227181 updateReadMessagesContents oUpdate flags:# messages:vi pts:i pts_count:i date:0i
f83ae221 messages.savedDialogs omessages.SavedDialogs dialogs:voSavedDialog messages:voMessage chats:voChat users:voUser
f85c413c videoSizeEmojiMarkup oVideoSize emoji_id:l background_colors:vi
f8827ebf auth.sentCodePaymentRequired oauth.SentCode store_product:s phone_code_hash:s support_email_address:s support_email_subject:s premium_days:i currency:s amount:l
f888fa1a privacyValueDisallowContacts oPrivacyRule
f89777f2 channelAdminLogEventActionParticipantLeave oChannelAdminLogEventAction
f89a6a4e updateChat oUpdate chat_id:l
f8ab7dfb inputMediaContact oInputMedia phone_number:s first_name:s last_name:s vcard:s
f8e0aa1c account.passkeys oaccount.Passkeys passkeys:voPasskey
f8ec284b peerSelfLocated oPeerLocated expires:i
f92424d2 channelAdminLogEventActionParticipantMute oChannelAdminLogEventAction participant:oGroupCallParticipant
f932b52d walletOnchainGiftActionBuy oWalletOnchainGiftAction
f9470ab2 updateQuickReplies oUpdate quick_replies:voQuickReply
f9677aad starsTransactionPeerAPI oStarsTransactionPeer
f9a2a6cb inputStorePaymentStarsTopup oInputStorePaymentPurpose flags:# stars:l currency:s amount:l spend_purpose_peer:0oInputPeer
f9c44144 inputMediaGeoPoint oInputMedia geo_point:oInputGeoPoint
f9c84973 onrampAvailability oOnrampAvailability flags:# allowed:0t buy_allowed:1t country_code:s state:2s methods:voOnrampMethodAvailability
f9c8bcc6 webDocumentNoProxy oWebDocument url:s size:i mime_type:s attributes:voDocumentAttribute
f9d612ef wallet.holderDc owallet.HolderDc dc:i public_key:b
fa04579d messageEntityMention oMessageEntity offset:i length:i
fa0f3ca2 updatePinnedDialogs oUpdate flags:# folder_id:1i order:0voDialogPeer
fa2bc90a inputMessagesFilterPoll oMessagesFilter
fa3efb95 photoSizeProgressive oPhotoSize type:s w:i h:i sizes:vi
fa4f0bb5 inputFileBig oInputFile id:l parts:i name:s
fa58b6d4 themeSettings oThemeSettings flags:# message_colors_animated:2t base_theme:oBaseTheme accent_color:i outbox_accent_color:3i message_colors:0vi wallpaper:1oWallPaper
fa87f659 chatlists.chatlistInviteAlready ochatlists.ChatlistInvite filter_id:i missing_peers:voPeer already_peers:voPeer chats:voChat users:voUser
fa89bef7 updateBotWidgetCopyQuery oUpdate flags:# query_id:l query_type:oWidgetQueryType user_id:l data:b widget_id:l wallet_card:1owallet.Card
fabadc5f inputPrivacyKeyPhoneCall oInputPrivacyKey
fae69f56 messageActionCustomAction oMessageAction message:s
faf7e8c9 phoneCallDiscardReasonBusy oPhoneCallDiscardReason
faff629d messages.myStickers omessages.MyStickers count:i sets:voStickerSetCovered
fb197a65 photo oPhoto flags:# has_stickers:0t id:l access_hash:l file_reference:b date:i sizes:voPhotoSize video_sizes:1voVideoSize dc_id:i
fb4c496c updateReadFeaturedEmojiStickers oUpdate
fb790393 inputStorePaymentPremiumGiftCode oInputStorePaymentPurpose flags:# users:voInputUser boost_peer:0oInputPeer currency:s amount:l message:1oTextWithEntities
fb834291 topPeerCategoryPeers oTopPeerCategoryPeers category:oTopPeerCategory count:i peers:voTopPeer
fb8fe43c payments.savedInfo opayments.SavedInfo flags:# has_saved_credentials:1t saved_info:0oPaymentRequestedInfo
fb9c547a updateEmojiGameInfo oUpdate info:omessages.EmojiGameInfo
fbd2c296 inputFolderPeer oInputFolderPeer peer:oInputPeer folder_id:i
fbd81688 baseThemeDay oBaseTheme
fbeec0f0 topPeerCategoryForwardChats oTopPeerCategory
fbf6e8b1 account.savedRingtonesNotModified oaccount.SavedRingtones
fbf902b0 sendMessageStopDraftAction oSendMessageAction random_id:l
]],
[63] = [[

fc36954e secureValueTypeUtilityBill oSecureValueType
fc878fc8 phoneCallProtocol oPhoneCallProtocol flags:# udp_p2p:0t udp_reflector:1t min_layer:i max_layer:i library_versions:vs
fc89f7f3 dialog oDialog flags:# pinned:2t unread_mark:3t view_forum_as_messages:6t spam:7t peer:oPeer top_message:i read_inbox_max_id:i read_outbox_max_id:i unread_count:i unread_mentions_count:i unread_reactions_count:i unread_poll_votes_count:i notify_settings:oPeerNotifySettings pts:0i draft:1oDraftMessage folder_id:4i ttl_period:5i
fcaafeb7 inputDialogPeer oInputDialogPeer peer:oInputPeer
fcdad815 forumTopic oForumTopic flags:# my:1t closed:2t pinned:3t short:5t hidden:6t title_missing:7t id:i date:i peer:oPeer title:s icon_color:i icon_emoji_id:0l top_message:i read_inbox_max_id:i read_outbox_max_id:i unread_count:i unread_mentions_count:i unread_reactions_count:i unread_poll_votes_count:i from_id:oPeer notify_settings:oPeerNotifySettings draft:4oDraftMessage
fcfeb29c stickerKeyword oStickerKeyword document_id:l keyword:vs
fd149899 documentAttributeCustomEmoji oDocumentAttribute flags:# free:0t text_color:1t alt:s stickerset:oInputStickerSet
fd3cdab8 communityForbidden oChat flags:# id:l access_hash:13l title:s
fd5e12bd messages.webPage omessages.WebPage webpage:oWebPage chats:voChat users:voUser
fd5ec8f5 sendMessageCancelAction oSendMessageAction
fd9e7bec topPeerCategoryBotsApp oTopPeerCategory
fdabbfcd messageEntityTonAddress oMessageEntity offset:i length:i
fdb19008 messageMediaGame oMessageMedia game:oGame
fe06823f inputGroupCallSlug oInputGroupCall slug:s
fe333952 starGiftAuctionStateNotModified oStarGiftAuctionState
fe41b34f globalPrivacySettings oGlobalPrivacySettings flags:# archive_and_mute_new_noncontact_peers:0t keep_archived_unmuted:1t keep_archived_folders:2t hide_read_marks:3t new_noncontact_peers_require_premium:4t display_gifts_button:7t noncontact_peers_paid_stars:5l disallowed_gifts:6oDisallowedGiftsSettings
fe5681cf payments.starGiftOnchainOfferTx opayments.StarGiftOnchainOfferTx flags:# offer_id:l offer_address:s expires_at:i message:opayments.StarGiftOnchainOfferTxMessage gasless_message:3opayments.StarGiftOnchainOfferTxMessage rent_budget:0l execution_allowance:0l forward_amount:1l fine:2l
fe78eecc walletUserAddress oWalletUserAddress flags:# user_id:0l address:s public_key:b
fe8b792b inputBotInlineMessageWidgetId oInputBotInlineMessage flags:# invert_media:3t widget_id:l chat_data:0s reply_markup:1oReplyMarkup message:s entities:2voMessageEntity
fe9fc158 channelAdminLogEventActionParticipantJoinByInvite oChannelAdminLogEventAction flags:# via_chatlist:0t invite:oExportedChatInvite
febe5491 starsRevenueStatus oStarsRevenueStatus flags:# withdrawal_enabled:0t current_balance:oStarsAmount available_balance:oStarsAmount overall_revenue:oStarsAmount next_withdrawal_at:1i
fef48f62 messages.sendMessage qoUpdates flags:# no_webpage:1t silent:5t background:6t clear_draft:7t noforwards:14t update_stickersets_order:15t invert_media:16t allow_paid_floodskip:19t peer:oInputPeer reply_to:0oInputReplyTo message:s random_id:l reply_markup:2oReplyMarkup entities:3voMessageEntity schedule_date:10i schedule_repeat_period:24i send_as:13oInputPeer quick_reply_shortcut:17oInputQuickReplyShortcut effect:18l allow_paid_stars:21l suggested_post:22oSuggestedPost rich_message:23oInputRichMessage
ff3b33b4 widgetQueryTypeSentTransaction oWidgetQueryType wallet:oUserWallet msg_hash:s
ff544e65 folder oFolder flags:# autofill_new_broadcasts:0t autofill_public_groups:1t autofill_new_correspondents:2t id:i title:s photo:3oChatPhoto
ff57708d messages.preparedInlineMessage omessages.PreparedInlineMessage query_id:l result:oBotInlineResult peer_types:voInlineQueryPeerType cache_time:i users:voUser
ff6c8049 notificationSoundRingtone oNotificationSound id:l
ff7a571b privacyKeySavedMusic oPrivacyKey
ff9289f5 timezone oTimezone id:s name:s utc_offset:i
ffa00ccc messageActionPaymentSentMe oMessageAction flags:# recurring_init:2t recurring_used:3t currency:s total_amount:l payload:b info:0oPaymentRequestedInfo shipping_option_id:1s charge:oPaymentCharge subscription_until_date:4i
ffadc913 storyItemSkipped oStoryItem flags:# close_friends:8t live:9t id:i date:i expire_date:i
ffb62b95 inputStickerSetEmpty oInputStickerSet
ffc86587 inputMessagesFilterGif oMessagesFilter
fff8fdc4 inputBotInlineResultDocument oInputBotInlineResult flags:# id:s type:s title:1s description:2s document:oInputDocument send_message:oInputBotInlineMessage
fffe1bac privacyValueAllowContacts oPrivacyRule
]],
}
