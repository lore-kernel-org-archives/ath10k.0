Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC60C606A31A
	for <ath10k@archiver.kernel.org>; Sun, 20 Dec 2026 17:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LQpwaPP2;
	dkim=pass (1024-bit key) header.d=kaechele.ca header.i=@kaechele.ca header.a=rsa-sha256 header.s=201907 header.b=kYa6/PGV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MT0EqPuQx8L5y6QJDn68H15SyeQ8EPhKGUxNz5tV0+k=; b=LQpwaPP2/b6MFw
	rickM+5bgw3u4nzMaW5DUDZob0JyTajoeuLGfNl70KPsJQPbVawH8H1VcI/kqqZJTeAaYiXX5qEn/
	HhNNkVIm3jYJEqOmdBUzvDNgMfFCEWbmMK5kxPs+RRJPhqY3kS8SP4JAp1cpi+1QZ2Yxip2bQQALW
	RwcRZtRBmMwAlAuCsdGn6UMNYgYe1VH9SXHPAMD4V6mv01+xZn2gyxA6DCuobhDE8xb4FG3b4wkS+
	2I1z1YUUbqymbcthrFZSf0iCvtWpJfDLP1BNw4xNc1BQs+QN9ocaw5WMYSFf8oL1iHorkQTLz0Id9
	WKmAv6bKjv1DyxDgAFTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfKqE-00000006cab-1b5n;
	Sun, 20 Dec 2026 17:37:02 +0000
Received: from mail.kaechele.ca ([2607:5300:60:987e::25:1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfKqB-00000006ca5-0WsH
	for ath10k@lists.infradead.org;
	Sun, 20 Dec 2026 17:37:00 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 005333BEC7F;
	Sun, 20 Dec 2026 12:36:50 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kaechele.ca; s=201907;
	t=1797788213; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=MT0EqPuQx8L5y6QJDn68H15SyeQ8EPhKGUxNz5tV0+k=;
	b=kYa6/PGV43EE2kI56LUXxi66AMOKtMA+2MPX4fQhcDnb8VXoKX+ij1oPN+tM/VLayTh01n
	yaokMPUPKPOCW2b5HndmBwxBGGJgxposo3XCYFx6p62Rgbm242qstBnbf61Vql2srjTPRJ
	srRKiLcX2QT7EAJ9nkNmsUBXeU0QZVQ=
Message-ID: <5e1d8b8c-1bd2-441c-b0dd-79756404c620@kaechele.ca>
Date: Sun, 20 Dec 2026 12:36:47 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v2 1/5] wifi: ath10k: complete key installation
 on WMI event
To: Tomas Paukrt <tomaspaukrt@email.cz>, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
 loic.poulain@oss.qualcomm.com, a.bondar@8devices.com, david@ixit.cz
References: <20261215204826.32040-1-tomaspaukrt@email.cz>
 <20261215204826.32040-2-tomaspaukrt@email.cz>
Content-Language: en-US
From: Felix Kaechele <felix@kaechele.ca>
In-Reply-To: <20261215204826.32040-2-tomaspaukrt@email.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_093659_381130_E00C64AB 
X-CRM114-Status: UNSURE (   1.97  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-15 15:48, Tomas Paukrt wrote:

> QCA9379-3 (SDIO) shows the same issue on group rekeying.
Tested-on: QCA9379-3 hw1.0 SDIO WLAN.NPL.1.6-00163-QCANPLSWPZ-1
Tested-by: Felix Kaechele <felix@kaechele.ca>

Regards,
Felix

