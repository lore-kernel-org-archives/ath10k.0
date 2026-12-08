Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A12606A31D
	for <ath10k@archiver.kernel.org>; Tue,  8 Dec 2026 16:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D2C8WRyl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlHX3LlU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y2E7DXYG/km0zoU1L04DJb3p7/6ACLAulLYHADzwC98=; b=D2C8WRylhkYyjG
	XI1h54LHp6BXuJv87w/ecF/ADNgn+SIlHyNnN12OAvJQYUlk2z/B6A7OEPK0DamQVyNX1q/NwLDbN
	OpV87wB/ISPAHm+SctLgkV254fOZPcih4eF9tUWQC3T3sMjrAB4N/Y8cdDlN9lPMEuNVFX4sjhTB4
	7LBHJEUGOt6xG5edx1/3lfyBtWDytK8RXbmswoxFTCrseGTpf6OQLCtd/7clUDn9VNlUzJR4jJcTV
	mGTjXaGcEw7mmCjLECdlHptWdhtuJa66Y1icJ/k8vaz8O6TftMX+YebTrvoAKKbt1kMsP/VaaCuQF
	FB4ZPS+SF0T/M3ayPnZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayBx-00000009eWM-2clI;
	Tue, 08 Dec 2026 16:37:25 +0000
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayBu-00000009eUb-2Syi
	for ath10k@lists.infradead.org;
	Tue, 08 Dec 2026 16:37:24 +0000
Received: by mail-lf1-x134.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so1608749e87.0
        for <ath10k@lists.infradead.org>; Tue, 08 Dec 2026 08:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747840; x=1797352640; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y2E7DXYG/km0zoU1L04DJb3p7/6ACLAulLYHADzwC98=;
        b=dlHX3LlUJJTlQ9+GTVQe5d9+vQm1+FMEY5Sfw7tpvYeN6Nizl4vggRvlgE5Yi1Uh6y
         niSFYGQwvTtyiq4dgcSsFOn5aCKZPOLKMAx1QtlDdq4TEw+MkO04CeOhegfjA35QR9Ye
         TiOX7I0x6JY2wO9JKdkrL1dF/X93qxIIbe3oYLaIp7vhWn8EHLlWq+Wx4FWuNGzDzs3X
         BtL+kUX6FkuwdCB2N8Sgxxl3C+8rjpVbILXP+84Bvm7LDlmKwZ9QPZd1k05loZ/pcY1O
         bSlHCmuiy4wbK2j/hi3Imqy9AxiXGvXPcmG3Pw1hoH8EBCnB1k2yEH0io9t9OkjBjjc3
         Ym6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747840; x=1797352640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y2E7DXYG/km0zoU1L04DJb3p7/6ACLAulLYHADzwC98=;
        b=Gt4DoYrFVJasqHuGVUOD6ETzIt5iC17TOjaGaV6zbSaSd12NjZakCFYmJaCmxqPVkW
         NIamWXxlEiM3mHz/uCkSj0tYEp6/0XRJvNWwpvg1vXv3Aj2EQcN+qlIuao/nMacDh1xf
         bjRoGNnw1H7Kl/LQlzifSKkNmoKBTWfCx+Dx9pFd2wr/d1TaDqUYGRsqvcX/0q/sDPeP
         fgleIHqG5WKlRfe/UCdf3d/nmNeLKqoae+Suicw4t7skFsPMWo46iWVHkVdmkROuJONJ
         YnK+HAemsWSUetMKVPNZqjAFn2ohqKJNGAPlhNZlxd/tBj9YSiRX3RxZZG32N5tRlcQ6
         rIRA==
X-Forwarded-Encrypted: i=1; AL+hErHHFfxzrCiPQsDPFu04Sr9OwUOH+YyKfw0ldEXKLNi3Fec1PbytOU1r1GXLrLErlXe7rnQQjWA=@lists.infradead.org
X-Gm-Message-State: AB4q+uEpwbYXKOjN9Q+jUqOS984GMADGPCwAo6/HBB6lKJ6d0YAqeyxB
	40WytqmXW4W0V9uuSThEuqCfXEtA+Ec4/ZoAVBMSE0lcLYb16OPIxdTS
X-Gm-Gg: AZFdTZc6hpg2UaMApwmcYrcJBzew0VSDfZAoi/2OaMQ/73fUigTTqeagv4fgPKkfbvu
	NRdH95COfPZcgljs1VEAss7rv4U2JBM+5o5cpOy9LrrwkYsTZjVgLMrX6Jl8W5/f/11e5ZSAbff
	shabLr6YKNzxa2Ln25Lth6yDK1sqIaw/4eOOLe3wb+/eOrXkFymEeEIu7oUTnl9GupyAU1/AJhw
	yMHURNTEax0ZvX8ui5kLDTUub/s4WneneMwwhiS2uykrCi8O4zjkUCx/iPOCKjFfX7tTzb36Ckj
	L5r4GQXtioL3avDy86Gv2Kvavt/KlfHm/r1fPKuCNyINcV8jiOdJ8f710mdugpoZy44qnL3naDH
	izBXP90DxQtEitB8NscqeotkP+/VXG1NP40hMutcGPS8bYGVzIfn8jnSch07Mq0bdPwnG64D4A3
	XKib079V/qQsgMnm9C41E3y/AqGGE/FAjAaLlvbmLJFPUoZJofucHrZfM5UKKcZy63AAOMYGvTr
	rnya2j5YzQ5t4vV6g69ABJk3reAlk8wNQa7lDgxF0MWhtl0joJDSh/1xv2oubuxw3NYvQPkv2pb
	wvMtoEsXDk//NYlTFiObUBKSBdd391+96PTZiYe5Q4UWHXI9Qt4=
X-Received: by 2002:a05:6512:631c:b0:5c3:a223:7c14 with SMTP id 2adb3069b0e04-5c3a2238072mr1119977e87.37.1796747839710;
        Tue, 08 Dec 2026 08:37:19 -0800 (PST)
Received: from tach01.nordicsemi.no ([2401:4900:1cb1:854b:e39e:e734:26a6:954b])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45964c3sm14947e87.29.2026.12.08.08.37.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:37:19 -0800 (PST)
From: Chaitanya Tata <chaitanya.mgit@gmail.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	ath10k@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH] ath10: set 'hw_restart_disconnect' for qca6174 hw3.2
Date: Tue,  8 Dec 2026 22:07:09 +0530
Message-ID: <20261208163709.645211-1-chaitanya.mgit@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <gmail-patch-mxdgikns.j83zarqvktvr@linux-foundation.org>
References: <gmail-patch-mxdgikns.j83zarqvktvr@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_083722_658298_A76B2075 
X-CRM114-Status: GOOD (  18.11  )
X-Spam-Score: -2.1 (--)
X-BeenThere: ath10k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath10k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath10k/>
List-Post: <mailto:ath10k@lists.infradead.org>
List-Help: <mailto:ath10k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath10k>,
 <mailto:ath10k-request@lists.infradead.org?subject=subscribe>
Sender: "ath10k" <ath10k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 08:00:27AM -0800, Linus Torvalds wrote:
> What apparently happens is that the firmware restart resets a wifi mac
> sequence number, and as a result the AP will no longer talk to the
> machine because the sequence number has jumped to the past.  End result:
> everything _looks_ fine after the firmware restart, but no actual
> traffic goes through.

I'm not the driver owner, but I looked at the AP side of "jumped to the
past", since that decides how special the special cases are.

No ath10k hardware involved: two mac80211_hwsim radios (hostapd AP,
wpa_supplicant STA, WPA2-CCMP, HT) and a userspace medium that rewrites
the STA's data frames the way a restarted firmware would, with a 500 pps
UDP uplink on TID 0:

  restart loses (last TID 0 SN = s)       AP drops
  --------------------------------------  ----------------------------
  SN, block-ack, s = 0..2046              SN 0..s, then recovers
  SN, block-ack, s = 2047..4095           nothing
  SN, no block-ack session                nothing
  SN, then ADDBA, old dialog token        SN 0..s, as above
  SN, then ADDBA, new dialog token        only frames before the ADDBA
  CCMP PN                                 everything, as replays, until
                                          the PN passes the old one
  SN and PN, then reconnect               traffic back ~0.7s after it

The SN case is the mac80211 reorder buffer: the window head is s + 1,
and a frame more than 2048 behind it is "out of date" and freed in
ieee80211_sta_manage_reorder_buf(). Duplicate detection alone wouldn't
drop it. So it is bounded to 2047 frames and only happens about half
the time, which may be why it was hard to pin down. It doesn't feel
bounded under TCP, though: with a restart after s = 1500, a backed-off
TCP upload put 47 frames on TID 0 in the next 43 seconds, against the
1501 needed.

[...]
> I do suspect that this whole
> restart shouldn't be conditional at all, because I see nothing that
> makes me believe this is limited to the particular chip my XPS 13
> happens to have.

Agreed, and two things point the same way:

 - If the restarted firmware renegotiates block-ack (ath10k sets
   TX_AMPDU_SETUP_IN_HW), mac80211 on the AP only resets the window
   when the dialog token differs from the existing session; a matching
   token is treated as an update (agg-rx.c). A firmware whose token
   counter also starts over would most likely reuse token 1.

 - ath10k leaves data-frame CCMP PN generation to the firmware (only
   IEEE80211_KEY_FLAG_GENERATE_IV_MGMT is set), and both install-key
   paths, WMI and WMI-TLV, send key_tsc_counter as zero. If any ath10k
   firmware restarts its TX PN, the AP drops everything as replays
   until the PN passes the old one, i.e. until reconnect or rekey on
   any long-lived association. I can't tell from outside whether
   QCA6174 firmware keeps its PN. Someone with the hardware could
   check the AP's replay counter (keys/*/replays in debugfs on a
   mac80211 AP) after "echo hard > .../ath10k/simulate_fw_crash".

Neither depends on the chip. For comparison, ath12k disconnects STA
vdevs unconditionally on restart (the comment there cites the PN
mismatch), ath11k does it when support_fw_mac_sequence is set, and
iwlwifi only when restoring its firmware state fails. In ath10k the
list got WCN3990 in 2c3fc50591ff, which also has QCA6174 hw3.2 in its
Tested-on lines, and nothing else until now.

> Comments?

Scripts and per-run data, if anyone wants to poke at it:
https://github.com/dotstar-systems/wifi-fw-restart-repro

If Jeff agrees, I'm happy to send the follow-up you suggested: delete
the hw_restart_disconnect test in ath10k_reconfig_complete() (and the
hw_params flag), so every ath10k STA vdev reconnects after a restart.

Thanks,
Chaitanya

