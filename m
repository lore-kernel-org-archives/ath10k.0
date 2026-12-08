Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCC8606A32D
	for <ath10k@archiver.kernel.org>; Tue,  8 Dec 2026 17:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RusjL+lq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cz8uGjnR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KISssyyealj0juZ2kQxFETjkhMlBXGaKMU3p1fZMkOw=; b=RusjL+lq8bURPw
	3s6Pvr1rwFpTz4HAuIwHFOIm/3B1UAtYOd0DDiFg2ZDjdzlTqOQQhBpsU/Qix6mnQgjub4B4oOkp1
	yq8LklktaUq19aoosd5fcD94yvQWbpU/fPd97yYYvRPtX91jupS3qBaRQD6m3g1x57Nl1dGph+9HK
	j++bWxdeTo+zkK18ywS25dZcZTnRsPIuHlPojkeESONTmDwE6eoG94cJjmAdFEfwnF5hhKwB/yavp
	/qvENCYMRbP7EtfR6sCOnH7xUTqhOSz2fdTLf09r0N9olUza6lOiF0p41wt5EBKhpV7kY7jYlikZp
	jByrB/H/qWxplulGi+Gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayfa-00000009m9I-1S1K;
	Tue, 08 Dec 2026 17:08:02 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayfZ-00000009m93-1anN
	for ath10k@lists.infradead.org;
	Tue, 08 Dec 2026 17:08:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CCBE360CD0;
	Tue,  8 Dec 2026 17:08:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 125EC1F0092B;
	Tue,  8 Dec 2026 17:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749680;
	bh=KISssyyealj0juZ2kQxFETjkhMlBXGaKMU3p1fZMkOw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cz8uGjnRnlA90zeZEInFhtVQR7WD+aO55ALoFsWXDniE7fC0z1w6JUPlxe0wL9B03
	 feRzifHWymqXLBgyxEt8c4fNBFQpuIRje8TqbPGgB3rBNGx1MtqccRWWT5zYr5QHo3
	 93jOoM9lHLdFZzuuN0eYMLKoAhFHxcqgf9fvEdBdvZpFcV6XM8kv0c02P4fAGJaKQM
	 7hdyKFZk2yFVzWS0EC3yDvM5juv/i3MSdCk3B6kY9Rq2X+ynBxUzG/GpVw9kL2yKtY
	 W7ls0A5Y+ShG13u7w3XMFd05fhcYSoTMzhJ5cqgFlLH9TyVMaNW7OsPLWoHD0uMq9Y
	 GSPKShNCSOedw==
Message-ID: <73bb26c1-dca1-491b-b53c-caa005f9bb71@kernel.org>
Date: Tue, 8 Dec 2026 09:07:59 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ath10: set 'hw_restart_disconnect' for qca6174 hw3.2
To: Chaitanya Tata <chaitanya.mgit@gmail.com>,
 Linus Torvalds <torvalds@linux-foundation.org>
Cc: Jeff Johnson <jjohnson@kernel.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>, ath10k@lists.infradead.org,
 linux-wireless@vger.kernel.org, Felix Fietkau <nbd@nbd.name>
References: <gmail-patch-mxdgikns.j83zarqvktvr@linux-foundation.org>
 <20261208163709.645211-1-chaitanya.mgit@gmail.com>
From: Jeff Johnson <jjohnson@kernel.org>
Content-Language: en-US
In-Reply-To: <20261208163709.645211-1-chaitanya.mgit@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/2026 8:37 AM, Chaitanya Tata wrote:
> On Mon, Dec 07, 2026 at 08:00:27AM -0800, Linus Torvalds wrote:
>> What apparently happens is that the firmware restart resets a wifi mac
>> sequence number, and as a result the AP will no longer talk to the
>> machine because the sequence number has jumped to the past.  End result:
>> everything _looks_ fine after the firmware restart, but no actual
>> traffic goes through.

[most of the reply omitted]

>  - ath10k leaves data-frame CCMP PN generation to the firmware (only
>    IEEE80211_KEY_FLAG_GENERATE_IV_MGMT is set), and both install-key
>    paths, WMI and WMI-TLV, send key_tsc_counter as zero. If any ath10k
>    firmware restarts its TX PN, the AP drops everything as replays
>    until the PN passes the old one, i.e. until reconnect or rekey on
>    any long-lived association. I can't tell from outside whether
>    QCA6174 firmware keeps its PN. Someone with the hardware could
>    check the AP's replay counter (keys/*/replays in debugfs on a
>    mac80211 AP) after "echo hard > .../ath10k/simulate_fw_crash".
> 
> Neither depends on the chip. For comparison, ath12k disconnects STA
> vdevs unconditionally on restart (the comment there cites the PN
> mismatch), ath11k does it when support_fw_mac_sequence is set, and
> iwlwifi only when restoring its firmware state fails. In ath10k the
> list got WCN3990 in 2c3fc50591ff, which also has QCA6174 hw3.2 in its
> Tested-on lines, and nothing else until now.
> 

The PN reset is indeed the issue here. I'm not sure why the nerd knob wasn't
set for that hardware version.

> If Jeff agrees, I'm happy to send the follow-up you suggested: delete
> the hw_restart_disconnect test in ath10k_reconfig_complete() (and the
> hw_params flag), so every ath10k STA vdev reconnects after a restart.
The Qualcomm team responsible for mobile connectivity concurs that this is the
best approach, so I welcome your patch. The router functionality is mainly
supported by OpenWrt, so cc'ed Felix to see if there are problems with this
approach from their side.

/jeff

