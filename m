Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38A0606A31F
	for <ath10k@archiver.kernel.org>; Fri,  1 Jan 2027 21:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W1WxyjNb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=McwOiLVO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MtQNxpJA9yZxePT5agcdxKpUs9mxwiElg3ihrOHdJxQ=; b=W1WxyjNbTB3lwwEgUpRFvqRunJ
	Q97mUVaN9IVpYkI4goQL5Z1NmfWnp2HGMa7Fw0icN9rgR0kXebB66CuBs0fkzZOc4GkmfutCezJXX
	LlxfliJFxVqNMTroECPoZqUieS2L5Ht+Ml1t0H6ruBzmsit5VXZW+BHM81DHni4BL6sJeAV1WSccB
	gjLRo+3hT7f3QwW+M850FTliH05/3rK0eCEYsn2sK5UdRjT/Z1Kk1AOt2cDtQzi7Ggtmy7BMG5MWa
	J90wBz5W3FcxgfsCpr7Kj8wlyXen7OiRbrOqdwDMN+BzM0xP6sj63MnFGu9Ltmcj3La4ib3bAf5ZL
	Ff3tLIxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjkHw-00000001uFK-1vhH;
	Fri, 01 Jan 2027 21:35:52 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjkHt-00000001uEx-3JTC
	for ath10k@lists.infradead.org;
	Fri, 01 Jan 2027 21:35:51 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6de3cd256a3so5501988a12.0
        for <ath10k@lists.infradead.org>; Fri, 01 Jan 2027 13:35:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798839347; cv=none;
        d=google.com; s=arc-20260327;
        b=WclWNxA51iEj3GL5v4SkfAO27Cy6L633d5Jteqdemxjol/d8zwYW2/dMtkVEUfVW9I
         CKTns2OwQ6IGh2nTptG+OPV3IqSEmzHeHlAWAE/WZ3yYBiMaYyvnuto8NzFzPjF7sbsX
         ynFcVd8IQrYs21hWrfhQgbmTQ0DJENkQe5zTFqJQRczZvtv1EkCrl3jAig7NZQK7Vop4
         b/QpNkUZEmKMeatHbowGj0ZugKV9LbfW9rQoCozh6DThWKMybKCbtyeZHP+Qc04V5Ezi
         /6HAl/7rCiGPkrz1MKM85Hz4m1j2Pl78IMxoim2g2Fku7ORn06nZFJeLXhiArTqPES7Y
         bilw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=MtQNxpJA9yZxePT5agcdxKpUs9mxwiElg3ihrOHdJxQ=;
        fh=EkX5Qls1Ep3uXbT8niSu0HWAgUPgUNx0AU+b+Qih/lE=;
        b=GArAOGztAhP5/DA1vqWs7IQXKMXy0s/aWahK5GmULm3ItWzyKKxCSFKdy07/KO3BJW
         aadEzMRAilNtqCJZSK/g+VWRH9bT2FEwbyz4jsbrHfFfJ7U2GwFbliKEnIyEtEwamEUW
         vN4f3vSuWBFt+dUb2fdijzsBkE1IH5uOdlUR4dWJmPtGUQ3W4g642qGv8jtsnUPhkH2U
         Y/nL1muFhd3LC9PijW9Z6prPbFPz15C4erDi2PBHD+akZwh6lOWCt1K/oIWZz/xI8YBG
         vqS7UL+vcrFZLypbr5CKpB/s97yLybs0odNLHsteeXXULVp9+eEKl9jq5JYjkOtw5wmC
         QElw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798839347; x=1799444147; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MtQNxpJA9yZxePT5agcdxKpUs9mxwiElg3ihrOHdJxQ=;
        b=McwOiLVOGhjgjhbqaN46RyOuiaYtvXPvXhkj5zn/TJtin+RciM0usQSr+FQgwmnUGc
         fiXpK9RDAQdXWu65wb+FFauGDupKz/lfBf3nxdvz+UbxfVkU5ME8g/4f0IgDxcMDoYtB
         GVGDbIjmVtQ8n3N5QtAwIw7ruMKzPBgCVbUcSQzE23OUQrxjLaYmBTF4INAHRRMLpwqk
         Faq4aJwsEvhwyOayIEkrQWH9XtCgJjt5qfPt7TzfWexX1S/RYwNwbIRaZm5EDTMVvTX4
         emN2as8Ai6pLGzRHi+dgwoO8TaeHSzso2mrrphYfHztJrJS6f0TPNGs726kWaieS0GCj
         AaGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798839347; x=1799444147;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MtQNxpJA9yZxePT5agcdxKpUs9mxwiElg3ihrOHdJxQ=;
        b=ojiYFNwIEs74UgtuJNAVraj4YoYVRSJhKx/rMAbcoILFbq4pyh5CBGc19plw9YpN7Y
         hE+qVpqRnZCROYGMoDjBPB3jWOBXp+uHXWAkLxSn/XNKfr6vSYur+pxBIKl5qEaXHKvi
         rOk+PqDvXTMyXSOaJvDI2pPCBPu3nzDo7/0LZoZF99gLcW2UJMEBgNuSF40QCy04Uk7x
         5mn21mgkIQS93I85udJC+NtcEVOROf+wdtMiqcj39VGAIDi17SG45WMFQs4EveaWatx3
         I59gqWwzL81cHJTz0YcBWv2N0XR1PKWL2g1kvDvGWpNuLD0S01KcYgIXuA+g1MHtPKBQ
         VvEw==
X-Gm-Message-State: AB4q+uHoGKV40pQaaeFPFQNOvpKz//zpGdvgmvY0lGe/Jpnfrn7E5S51
	7xeKZ+/EXQRpX/Fbp3abvbx3y0cCkiQMn+1Oy/g+3SP80QqErGYriV6dNq81W6/sqkvSFPXezXq
	pR7VpNufN0viI0/XCOmSsEJMkC5CCbqTijEoU
X-Gm-Gg: AZFdTZeTeDDeiN81mnXTMRIaIzif4WGlcyMfZeDqNkqU/3wY5pSuJA/BukDBU0d6EUT
	t4GVJ7ZXqjqXlEOO1eDdn5xPLemXc/erdB5OUYKAROzdeDF18VH/VZlJbFLa366oPcnsGgMKpxe
	lQocg+bnERMr8sW4Qat7ddNB1KtlK9O3vwR+ekx0XJZTtfyCuxuhZOpo5D4wRZY8P8+gYr99+X+
	osgF/zmid+btewm1XVJewTgear8+48f1IfTlBhciJvuAn2+azt4Ey9kNjAJNP3BNIzgVzaT4g0f
	HJK6dGSUn1+DAF+4fxZPJD4B4kWQ+WPeWVieylpIJKOrwSkDTXH9gFnCyfvZT1I/rEreQyAIATw
	y4QwgOCGwb6FVoD2OSAffqcejZmMBERsHroRcwJcOBLVtwYx4utTCLg4fE28k4qDRwQRZSHG1kM
	KP6w==
X-Received: by 2002:a05:6402:1d50:b0:6d0:d358:3d57 with SMTP id
 4fb4d7f45d1cf-6d2fcc61adamr17111905a12.4.1798839347010; Fri, 01 Jan 2027
 13:35:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Tom Janssens <herrwaldo@gmail.com>
Date: Fri, 1 Jan 2027 22:35:35 +0100
X-Gm-Features: Aa3M54q21wW-yoqpCluYRBDVBFU7stXhRFcYDVVXTiMo5RSUTaYzgNf8ITEQB4s
Message-ID: <CAAsBusO0SczZNAHug3nTRUb2zM7f+v5gyFb9aqWNYRc6TdtxUA@mail.gmail.com>
Subject: ath10k: QCA6174 hw3.2 firmware hangs, gone with power save off (WLAN.RM.4.4.1-00309)
To: ath10k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>, 
	Jeff Johnson <jjohnson@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_133549_869460_2EDC97E0 
X-CRM114-Status: GOOD (  23.48  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,LOCALPART_IN_SUBJECT,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all, Happy New Year

The firmware on my QCA6174 hangs about five times a day. With WiFi
power save off, it stopped doing that. This is the separate crash
problem I mentioned at the end of my mail of 27 December:
https://lists.infradead.org/pipermail/ath10k/2026-December/017707.html

Setup: Dell XPS 13 9380, Killer 1435 = QCA6174 hw3.2 (168c:003e,
subsystem 1a56:143a), Ubuntu 26.04, kernel 7.0.0-48-generic with the
stock ath10k, firmware WLAN.RM.4.4.1-00309. The APs run OpenWrt 25.12
(mt76), 5 GHz, WPA2/WPA3 with PMF. I haven't tried a mainline kernel.


Power save on and off

Same laptop, kernel and firmware, one run after the other. "Restarts"
counts both kinds of failure shown further down.

  power save   PCIe L1.1/L1.2   hours   restarts   restarts per hour
  off          on               56.3          0                   0
  on           on                6.7          2                0.30
  on           off              36.7          8                0.22
  off          off              24.9          0                   0

The last run is still going. So 10 restarts in 43 hours with power
save on, and none in 81 hours with it off. Turning off L1.1/L1.2
didn't help. The normal PCIe L1 state stayed on in all four runs.
After each restart the laptop reconnected automatically, so these
aren't repeats on a broken connection (see below).

The table is in the order I ran them: the crashes came back when I
turned power save on, and stopped when I turned it off again. I'm
leaving it off now and will report it if a crash still happens.


What it looks like

Either the chip reports a crash:

  ath10k_pci 0000:02:00.0: firmware crashed! (guid ...)
  ath10k_pci 0000:02:00.0: failed to get memcpy hi address for
firmware address 4: -16
  ath10k_pci 0000:02:00.0: failed to read firmware dump area: -16

or the driver notices that it no longer answers:

  ath10k_pci 0000:02:00.0: timed out waiting peer stats info
  ath10k_pci 0000:02:00.0: wmi command 90113 timeout, restarting hardware

I have ath10k traces (trace-cmd) of eight of these, five on 00309 and
three on the older 00157. They all look the same: the chip suddenly
stops sending anything (WMI events, received frames, TX completions),
and the driver finds out up to about 12 seconds later. I see no
unusual command or frame from the host before that. In the clearest
trace the chip had already been silent for 2.4 seconds before the host
sent anything.

In one trace the chip went silent for 3.5 seconds and recovered by
itself. It then delivered 11 beacons in one burst, so the radio seemed
to be still receiving. It crashed 22 minutes later.

Kang's recovery series adds a restart when the chip can't be woken
over PCIe ("failed to wake target for read32 ..."):
https://lore.kernel.org/linux-wireless/20261201-recovery-v4-v5-8-f980968eec16@oss.qualcomm.com/
That message is not in my logs at all, with 300 crashes since
September. The driver can also still read the Copy Engine registers
after each of them. So the chip still responds over PCIe, while the
firmware on it seems to have stopped.


What happens after a crash

The driver restarts the firmware, usually within two seconds, and logs
"device successfully recovered". The laptop stays connected, but the
connection is no longer good:

 - Upload drops to about 20 Mbit/s. In one test it went from 22 to 481
   Mbit/s, and download from 170 to 621, just by reconnecting to the
   same AP.
 - Packets marked EF (ssh uses that by default) can get lost.
 - It tends to crash again. Without a reconnect the next restart came
   after 20 minutes (median). On a new connection, if it crashed at
   all, the first one came after about 6 hours (median).

It stays like that until I reconnect. The reason, as far as I can see:
the restarted firmware numbers its protected management frames from 1
again, while the AP still remembers the higher numbers from before the
crash. The AP takes the new frames for replays and drops them. I think
that also stops the two sides from setting up frame aggregation again,
which would explain the low speed. A reconnect gives both sides new
keys and counters.

Linus' hw_restart_disconnect patch (13781efe819f) does that
reconnect automatically, but my kernel doesn't have it yet. In the
tests above, a small script did the same. It repairs the connection
after a crash, but it doesn't prevent the crash.


What else I checked

 - Traffic: it happens on a quiet link. Over nine days in December, 70
   of 71 restarts came after 10 minutes with less than 20 MB of
   traffic. The link was that quiet about 78% of the time.
 - Firmware version: the older WLAN.RM.4.4.1-00157 crashed about as
   often, over 35 hours.
 - AP: it happens on both of my APs.
 - The DMAR faults from my earlier mail (link above): 60 per hour with
   power save on and off, so they don't seem to be the trigger.


Questions

 1. Is this a known problem with power save on this firmware?
 2. Is there a debug setting or a test that would show what the
    firmware is doing when it stops?

I can share the traces and logs (anonymised) if they are useful.
In 296 of the 300 "firmware crashed!" cases since September, the chip
no longer answered when the driver tried to read its memory, so there
are no firmware registers:

  ath10k_pci 0000:02:00.0: failed to read firmware dump area: -16

The other four, between 25 November and 7 December on the same
firmware, did log a firmware register dump. All four came after an
earlier restart without a reconnect in between, so they may be
follow-up crashes. I can send those register dumps to Qualcomm
privately.

Until there is a fix, turning off power save may help others with the
same problem

Regards,
Tom

