Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE80606A31A
	for <ath10k@archiver.kernel.org>; Fri, 25 Dec 2026 20:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LKhxIvlw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SFrxTsZj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BTJf0cmHAn6vSI48lwGXNhZO7tHrtVg3ECxgvV11g1s=; b=LKhxIvlw5ftFJ2
	z99YY7TJ6MrVjbUTsbNxWCJBBVsLac+8tBwRPTVSryyYqAou1UY9xLTZlKmmWWr2Mg/91G+2gwaUt
	lUyc2HvvNqiruHdHig2DqMtbkAs9oHiBZiT7rVV+B1heUm05zfawHWs949Us50w37B4PuYrlWzKvg
	bWGrh/kvfebdVCiQ8foCEqg3gM5VQdqcrwSizygNbj72PZjydQb15LKD3O62P+s1oJU+ivGN6a5rc
	/BkgsKXPWMzT7mMwouB+eeHgQl/bzPIuOuQL405lZe7vg8SgFPo3tF5nHsCBfmlt6UdjtXzHmuhxs
	Xz6IUeilY2iQCGV9q7Ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhBtH-0000000GkGt-435G;
	Fri, 25 Dec 2026 20:27:51 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhBtE-0000000GkGW-1h8T
	for ath10k@lists.infradead.org;
	Fri, 25 Dec 2026 20:27:49 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38adaf3b69aso3888195eec.0
        for <ath10k@lists.infradead.org>; Fri, 25 Dec 2026 12:27:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798230467; x=1798835267; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BTJf0cmHAn6vSI48lwGXNhZO7tHrtVg3ECxgvV11g1s=;
        b=SFrxTsZjil6mT+7srB/XCZC5o794WmI+tXBcSXmeShFa7ICxpUpE4tQvKa8qzuuGGo
         4j0iniG9+Ie7w7jp9qq+Kq1abTXCJBaje7QiUIkBvWUP/ydZ5XQSmV5zIKVP598vX0xU
         JJ31Ho1W5u6swQcfNkb5dJMAbvgqpo5/fCoZZ3eOXRrzaAMSokmqsPDt2krL7yOZxF6g
         sTnM0+GOss0xl0GQeun6hj0OtvkNKJHxrRaqXbZY3dUuyji0xyHyxebYvHocWYRbMipf
         keZhy87srGmQEQ0zsua9pLvg1/Dcis3qKGxBIB4gr2R8dVXOc7w/zNnn1qCgDmNd6o6L
         HqrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798230467; x=1798835267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BTJf0cmHAn6vSI48lwGXNhZO7tHrtVg3ECxgvV11g1s=;
        b=NjvtQlWX+n6rxvtclTyTnWNFloP4ce59teH1KmEqEvpKlsFHmlemcAPO1cbAduN8dV
         6K5EuN2YQdphhR21u9oVBBhDTBj3Y1HTJFHmg8RYhm39rw0ymvt04q7vKeL91u7g5IAy
         3gzoIfIGccIx0caKvyiqSxHJxrsVafkz/iM2gDBm6FwfEaf3BzEEeQWTNpcjLdDIIi+f
         lcfAhR8MeJY9lWRutkTfJeCsY4zX4GD1aEqiXY+tHCIw6kc3GPcT8pKJntOhp/+E3rHt
         mY+NkLD9+ioNF31OZPIUiHOWyHqXMIil8YRP2GUcIrd/yhhExAT3E/Uu5l9gIRj127Rf
         KrYA==
X-Forwarded-Encrypted: i=1; AL+hErHmOUGK71OZq2HBPp4UDlPNWcfiSZyHsroFs/cBbaG6TyFaFVvH51QZoiBICMyX5yZSu1thcDU=@lists.infradead.org
X-Gm-Message-State: AB4q+uEwTY2HnjhrJ+iwdh7RzaS5c3BlwwP6uL/LYNJKXojUhK03A4Pa
	adhG85Cbb0Nj7/Bis3AArHPtHfM+BJWOqNBYsg+SegRLeCYsIgE3mXFaBug9NCRJ
X-Gm-Gg: AZFdTZeheThF6K0kdX6r2QEGcMQGeQk4ipef2X+62UnoGBE17vvDTWdaqhBQhNe+xx5
	OvB51hf2V9n8XUbed5mqYgB9eRnNhHb2kp3ZrQr0T/9uA0wSmHeV8xsD6HtNuuLFSrR/r/MCMNd
	qzC+CXcVHmjyiFki8B288003mKb3x/0L/Got01AyDkYKNnahWjSCicrK2r4UjIoOvgvaZZdl08V
	rap8RROBFsc/eVcaMKrF+DgyMSRzVfxoeaxQXQxz6gtlit65Sw44uiPRzx+B5QjUUEryUPJJyPh
	dx+L+G2qCcPFrsNOvYhsUkf7CsTfbUndGgvdkut229e9nM0DyoEjXZSduf6aIaqwS1GAUsxB15m
	lIIquZP1hDwjDVBKCbarCS5dtv2gm0kAozblED9EV+g1LeTpfxCBc0Rgj7hynm5uqTwNhTnqahQ
	jztpLMZVIibk/aBY2Z7Hj1A3ODDBwEqaDMNuuWbmOQJ6XogAVtOISADo1rY6HewdA9SkvIPOcKD
	Bwc4VIFCFliCMY/NnfGbXHn01so0nQn8NpN8NvJgelzoGvDXMneTu7jk6nQKmWByy+rq3B8pHNf
	A6+2LltWgeHbWl+FJKqn6YWeKJ9njjDLJoU4MrZf6IyeIAlrtY4=
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr13724439eec.22.1798230467148;
        Fri, 25 Dec 2026 12:27:47 -0800 (PST)
Received: from dell-xps ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm15385283eec.11.2026.12.25.12.27.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:27:46 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
To: Orel Fichman <orelmz@gmail.com>,
	Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org
Subject: Re: [PATCH] wifi: ath10k: reset TXBF before taking the vdev down on disassoc
Date: Fri, 25 Dec 2026 17:27:37 -0300
Message-ID: <20261225202741.2303215-1-fabricioakio@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128-ath10k-txbf-disassoc-v1-1-c714edd639a3@gmail.com>
References: <20261128-ath10k-txbf-disassoc-v1-1-c714edd639a3@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_122748_605736_5F3D34D0 
X-CRM114-Status: UNSURE (   9.29  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Orel, Jeff, Loic,

This patch fixes the crash on disconnect here too, on a Motorola Moto X4
(SDM630, WCN3990, firmware WLAN.HL.1.0.1.c2-00498), but it is a partial
fix: the TxBF write can crash the firmware in more than one place, and
this only covers one of them.

I sent a patch on 11 October that removes the write instead of moving
it, which covers all the cases I found:

https://lore.kernel.org/ath10k/20261011-ath10k-disassoc-txbf-v1-1-51e09115042e@gmail.com/

I tested both on a 7.3 based kernel:

                             this patch    October patch
  disconnect                 ok            ok
  resume, without WoWLAN     crash         ok
  hw-restart from debugfs    crash         ok

In the last two, mac80211 replays the disassociated state on a new vdev
that was never up. The write crashes the firmware there even when it is
sent before the vdev down. From the hw-restart run:

  [   53.211228] wmi tlv vdev 0 set param 45 value 0x0
  [   53.213037] wmi tlv vdev down
  [   53.459600] fatal error received: err_qdi.c:459:EX:wlan_process:1:
                 WLAN RT:307c:PC=b00c8334

The same write sent alone, with no vdev down after it, also crashes it.
The replay happens again when the driver recovers from the crash, so the
firmware keeps crashing.

The write is not needed, since ath10k_bss_assoc() sets TxBF again before
the vdev comes up. I will send a v2 of my patch on top of this one.

Orel, could you check whether your Nokia also crashes there? With wlan0
up, not connected, and CONFIG_ATH10K_DEBUGFS enabled:

  echo hw-restart > /sys/kernel/debug/ieee80211/phy0/ath10k/simulate_fw_crash

Or, if suspend works on your device, suspend it while connected to
Wi-Fi, without WoWLAN, and check dmesg after it resumes.

Thanks,
Fabricio

