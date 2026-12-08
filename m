Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49945606A680
	for <ath10k@archiver.kernel.org>; Tue,  8 Dec 2026 18:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=brHnA5Yw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaZgefpV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IolwSAkflXalb7rW/hLQ/gjz8lppR3hFCpZ2Q20UQNg=; b=brHnA5YwwvoftK
	1A3an/b18cy++DM5sHPpij+W0SQvh9vOSeTYmwMOOtPA/5LIJ7HV5wXODEAYijJBzSxGlqX7ZE+Pt
	Q5ZgYWNNpw7FTGQqg0JdjJXruQOpiFdnYaLTBSEJ7TV/1c15VDoKvqIV5VVm/mHeL4EbFbNzoxYxp
	TOxS13GvetdtEDGB58dBD58xbgL812TyH+vRGchl67DV6Ea3qnwMruKzXgHdOrutEr4dS/d4SYW1r
	maaZy0NcdA9veYHd+L5oxni6laouW2lrlBcUNSTNNKZvxswCb/MQ9iCMqvmEdiMIwTD6a5hmtzVvw
	4KeimrbjmkndKkspkaJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazrm-00000009y08-3EmS;
	Tue, 08 Dec 2026 18:24:42 +0000
Received: from mail-lf1-x12b.google.com ([2a00:1450:4864:20::12b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazre-00000009xud-42Kc
	for ath10k@lists.infradead.org;
	Tue, 08 Dec 2026 18:24:41 +0000
Received: by mail-lf1-x12b.google.com with SMTP id 2adb3069b0e04-5c39f9b64c2so122721e87.1
        for <ath10k@lists.infradead.org>; Tue, 08 Dec 2026 10:24:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754273; x=1797359073; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IolwSAkflXalb7rW/hLQ/gjz8lppR3hFCpZ2Q20UQNg=;
        b=aaZgefpVaDhXOc9W2CDXttfqhTWKUCZv06EFe5V0iLDZ+j+EjAUxQVjXvc0YG6Fu21
         wg+VMazanTe3er0EL2OlDZSM6zxuoEtCKalSeXVLp94+TaoDVHvvbGtwECwF02hPqK/4
         GeuxxxtMf0iHi6Y+QVAgfOzWDx9I7YXZkilu1U5ZMPzBZ6avM9g+jgCL5DN+i9RbwhbG
         G6rmaDW3flMQLaUABgJUEsOkLoIQvYmFkuk5jZne9QNU0EPjfwU57zHR52yUNURsof7j
         OHG4zGZ/atI7AJniigyPpKsO92D11s+sriTx9XR9Y0gFBtRTnIGdZW8ta1M14EpZqp9J
         FFmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754273; x=1797359073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IolwSAkflXalb7rW/hLQ/gjz8lppR3hFCpZ2Q20UQNg=;
        b=OtAbs/3vSvlRpuvDtOKocO9eiEpQni/KGIEr9M+GmAnSV0fdvCiN+PIQvFHBl22PCo
         Wv3nm+K77S2osg125nN3sIOvF+K9Icg8y6H6uIw8AI5TJFkGJ3bhQ05VxXrvheLkkf8i
         FAWTj+8bPnsw6nfnJXc25cXAWvTrd9Fn0h+sRlLBooPM42B2UV4jRGNRKLWRR5wP79z7
         gVvPnyXeGpUvRWtdtjIrAtr/TJ7hyYCnZWQj5PfhP5dhMXPZtTb2sNWoR/UKygn3GNkB
         QWj2aetvZFmDHuqqp+C9bylugRcw2LFBl9RuuaDEdhDLFmHG4EQyCD2/iGyEp6zdQmx6
         8BPA==
X-Forwarded-Encrypted: i=1; AL+hErFNZ5gkoLy6KQWJmd1wWSgKKp/tntwVbIH1wUnF1UL2J1R0qUCI77YApfEnJPjZItnGRRagktw=@lists.infradead.org
X-Gm-Message-State: AB4q+uG05q+5cpp0lPZQKhR4FV1XwON9Xdva8/Nn8ku4DSSerMC8AZH0
	8+WyIws4q1lSwU35EMQBs71GD8UkFlI8srrHgYiFXx52hl2qSN2w4YXTuFhqfnLA
X-Gm-Gg: AZFdTZcYLWYGxoCCbYv2QzxYZQ+j9/rqtUuayFPN5IfeeF51k/Y9tY+8ABd9U49UQ+J
	cvY5zFT1FhQ+6hhviQEb6hLzgxV+/I6WzDrhbGiqQ3DDo+veCO4uzayVao86WVzHpApBlMo519X
	8gwVbjPqOIw4O6dHfZdye0K7Z4JpfoQyL2xyXLgPGfUYZ+YTIndhkQxvfL8SC3xt5jQrnRcGpMl
	K9PyOJzqqZykv7Ky6T5Zop5/1DC1eVcGe+MkRwxpJS24z2OlX4h4vagB05VXmHkaMeGKk/fblOQ
	XnFU71bJTQxs0Y4K4Q2iNKzgmomnzVhIgQai7Q+FmioiTiGs9ArM4JTvBZCTx0sYZ6xJb86W/m2
	j+NLmqOeZuA5JOjBXkWQ/iDKNiskN5P3cdBfBv3r/YYvm7ycoDgs90vPn4wC4LD4CKzYOtos3vp
	exi3Rz7lY2H1KR5wrpgqcOOUkScNrp/vCLe/zGEPDI05sFgBwN+VyruYbChz8AawsWHxtZEHQS/
	Dw6BizEeSp6kOipGqJSzzwVkxvXb+mIL4fgYSm4b9Fp38D0oXy1A7OPmhvh72EJoysXZE9+WkZ4
	NdvPk8+cnQ3mGp3JPcamVoDJrrtz08koVTrbk/74NGyMVLMbCjw=
X-Received: by 2002:a05:6512:3991:b0:5c3:a326:5e85 with SMTP id 2adb3069b0e04-5c3a8fd5b56mr820605e87.12.1796754272670;
        Tue, 08 Dec 2026 10:24:32 -0800 (PST)
Received: from tach01.nordicsemi.no ([2401:4900:1cb1:854b:e39e:e734:26a6:954b])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4468e35sm82856e87.12.2026.12.08.10.24.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:32 -0800 (PST)
From: Chaitanya Tata <chaitanya.mgit@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Felix Fietkau <nbd@nbd.name>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	ath10k@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH] ath10: set 'hw_restart_disconnect' for qca6174 hw3.2
Date: Tue,  8 Dec 2026 23:54:22 +0530
Message-ID: <20261208182422.724124-1-chaitanya.mgit@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <73bb26c1-dca1-491b-b53c-caa005f9bb71@kernel.org>
References: <73bb26c1-dca1-491b-b53c-caa005f9bb71@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_102438_169952_90F00184 
X-CRM114-Status: GOOD (  11.51  )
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

On 12/8/2026 9:07 AM, Jeff Johnson wrote:
> The Qualcomm team responsible for mobile connectivity concurs that this is the
> best approach, so I welcome your patch. The router functionality is mainly
> supported by OpenWrt, so cc'ed Felix to see if there are problems with this
> approach from their side.

Thanks, sent:
https://lore.kernel.org/all/20261208181717.710199-1-chaitanya.mgit@gmail.com/

For Felix: only station vdevs that are up are disconnected, so AP and
mesh interfaces are untouched. An ath10k used as a client (e.g. the
uplink of a repeater) now reconnects after a firmware crash instead of
staying associated with no traffic.

One question I expect, so answering it up front: why not just send a
BlockAckReq to move the AP's window? A BAR can only move the
recipient's window forward. mac80211 releases frames up to the BAR's
start sequence number (ieee80211_release_reorder_frames() loops while
head < SSN), and after a restart the new SN 0 sits in the half of the
sequence space that 802.11 treats as "before" the old head, so the BAR
does nothing in exactly the case that stalls. DELBA, or an ADDBA with a
dialog token the AP hasn't seen, would reset the window, but nothing
short of a new pairwise key resets the AP's replay counters, and an
EAPOL-Key request for one would itself go out with the reset PN. So a
reconnect is the one thing that resyncs both.

Thanks,
Chaitanya

