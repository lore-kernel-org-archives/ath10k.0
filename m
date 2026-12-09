Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7E4606A31D
	for <ath10k@archiver.kernel.org>; Wed,  9 Dec 2026 11:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZJyRiVdT;
	dkim=pass (2048-bit key) header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=VhqpKOm8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+UnWJsWsqiW/yaBGsYNpA/rlJacWIMGrM9tvG4RnBow=; b=ZJyRiVdTu/MrBj1P0qJlWVY6G+
	qBqpzzLCBDcscSdW3ftzyJD4IAWpp0BvOs54gt4e6z8+1aE+kWWsBxr6Y8EKCLz3xYka8lWPdcICE
	xU2T6RvSG91AzkUor63AoiyQm8DEM4bXXCRUzQi6ickA4Upp/+hcdKfha/4M70DN3adexBeTAEIRc
	25K4HD7CFuJuD+54LEjD+K+zGwjOcHcBtExwqb4AsMvWD2sysTdYccq7MqV56tiQyVq0YIadcwlAk
	4eA+QZVTuUPOAc7cc9N68ODTc+Di+TgqIOt000j9+HyqZjh/DZYTiNqAXhma+T712+uFo/wmus+9X
	e63b7Ttw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFqZ-0000000Bp0U-062x;
	Wed, 09 Dec 2026 11:28:31 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFqU-0000000Bove-2hbi
	for ath10k@lists.infradead.org;
	Wed, 09 Dec 2026 11:28:27 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c52748f6330so115599966b.1
        for <ath10k@lists.infradead.org>; Wed, 09 Dec 2026 03:28:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796815704; cv=none;
        d=google.com; s=arc-20260327;
        b=XC+P7YeBIsCbvd2noNjgZsQA+UhXzzdqPNF7VWi90FyWfC8WdMQq2ixBu0yQLK0GTL
         /uspnaYdTa8BaizQhO5WCyEmJYq5qD0QyBN6Gq51ZAUECoL99Z+qiUgKFOpmZJ8XJGjN
         5Oar+gK3QTQXj2ubRjMciCBOYGN/ybehzApcVIA2LUvS6DwBc5exYVnRT3V71nj2+ZD3
         XaFnWCc5YDgkL8b3fbnoq84mJGPyCaUv4W3mV+XQgp80T+/4LWd6chEKfyqyu2j3yG8I
         DxkZrBiAhTqQMl5aJS3PWmnMBcTDwMVxYn4Qr1S6AG4xhVcxxSrLMheEsiqIWFmen6kg
         cnBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+UnWJsWsqiW/yaBGsYNpA/rlJacWIMGrM9tvG4RnBow=;
        fh=rj4lvVreWEi/mszoJwGFOEXPCl8nO2FPzkrQKM09jUM=;
        b=siKL7F9e0LXUjXd4mA7jGuLJTi+yXzKcVSD5eRMQvojTJez2md3cq0vqBDIMEhmXFa
         9z0frOPto/1/1Aq6KB34+VfJ9N1YVlzppIvXr20rDMp8zTU16DL/oyygI3NXRZMnj8Zd
         dZWdQf9C3AZ7XV3rEto0vhqDBVwBuK2xKxft0fM2Gm7mLth5Gl91BWZa2IpUmK5lGmyb
         LcvpT3HOVTJYswWL/3UCH19Ou/Sv/W1JQ95KstMu5+607SYve1M9Izd172kiQYeL+vge
         piFs7lgBvDdI6EhQeJ6GRUgvSt7D0Id1VQoA1kyYUUXU6EfhV3VAimldY/DbKG4gtzbF
         S+Og==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nagashi.ma; s=ggle-ngsma; t=1796815704; x=1797420504; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+UnWJsWsqiW/yaBGsYNpA/rlJacWIMGrM9tvG4RnBow=;
        b=VhqpKOm8HSZ/d9NT+LnXq3ldUk5Vc4gcIePmYikloC3qzXcCWyn8MEdyRdOvdqaox6
         1yQVwkLIvfOcwKS7Elnz/p1J5eQOGESdUp7rvLN73UoyH4bjg1v9ELF2B2s+X6D5gMR5
         Qm7mgCZLnZYBJmFowKHGrxiwpAFQvdf3rAJWOKo92Wwf0jg259O1Xpg3Wra5Pg4Ie6+a
         DF/KesKcZ+JExI5RzfGxtxiBopqWMMsvRa8uPqdOS1PThOz31zmfyahV/G9iIDkmAVKW
         DIOFQP/mpAWZhlaFck3fEtyBvyHh69XEBV3VncbAL2exMoCOLDdwxs+/W6gapDTxvQ3n
         wF8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815704; x=1797420504;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+UnWJsWsqiW/yaBGsYNpA/rlJacWIMGrM9tvG4RnBow=;
        b=RQ9mcRIj0nzn8CmwVaJnWWdgl5VuE4Jcv/mwL/Bvzz/YBUG9eBaSkyoswvA4tHeEJK
         ws1zXhzYrpYIxIRKyPHIqAX5yhUjlC83nzIvhgCCieMUYjNX64PPaXwORcLghAb9Lbzp
         BHSRpHbCe3QDrhGq+cDqVKXHP8NhAE2Z/5zbyUqyhRJWPCGn/ndWH/f/I1ql3FGZ3h2S
         bBxMxv3iVgjaGkWXIJxwUFZaLaY0pjh70G3elhGLDZrg7HXJ1To5AG6S91ZqzB2X5da8
         ZiBci0YZRP9TH29xml4VI2SV5PUiHsHvCgHcOpyKvadT77HIb4fgiByCfuXaVYVe0yIp
         Ov8w==
X-Forwarded-Encrypted: i=1; AL+hErGKtxptLcP+ZqqtKV+/iuOqWwtNTag2i+drnLprV2OMzGRyG/Qo5wJ8qu/AMbetrZQdZCDO2ak=@lists.infradead.org
X-Gm-Message-State: APuU4Z+pPdXSTSI5a+ur6nwn0kaIM/toA6fdE40wUDSybT/bbumq5MMR
	851KrzBgr8wVIUcCrWfhDnpHr8YUn8esV7ZXFX54jIBdFBOj6Sqtk/ZYxGqssBTqI9O3YS2D6SO
	0LzG7j6quFXYjRakiHkT0w+EsAI/hy2ncTy3ANz2i7JVpku+UNnhYB3+aSg8=
X-Gm-Gg: AZFdTZcjFVVokkqhbSDPna5kBG0eikyuycm++v/VaR3Ob0A52xKM153sVNA0HkgFhkA
	ziVSOni+Hpa3FHmZr+3P3iyQOo+E5yY5Hm/a2RDxvaKaCQYLR0YkD0DEHIMG3P7tVpCCDOLw5A8
	skIu4FVl1lztn7w7r2s4eauZNtpqBYozEWajEDcL3qBi4+d9+R76Mb9cWW6qTyIcU+5cOb/PniW
	2w9HMMXhJAuM9WrnDcCtyIYYkpic/873F0n1IgnMCz4HLbuSBWzLRiylhnymNxRLBleSAdarZhZ
	kwJ5K4JPjbrB7g30hdlZA/MaSa3hr4HUr29jPQna1JpqoLirA2lJa5gDx4ORY8tOph1dLaAtZYG
	2qLw1kBxaMF0ZHa7yYXsKYkHriSKYMP/jX/JstLcmHyYayCVk2aPNp7yJZUh/5+DNBP81Ob9Sea
	9xtiu+yGjCGWWBc4El6lXk3u76NkIvhA7hfjNcBBJhv2gNkm+oTpVqJA==
X-Received: by 2002:a17:907:9582:b0:c41:e0c0:e6b7 with SMTP id
 a640c23a62f3a-c55960995famr176851466b.12.1796815703935; Wed, 09 Dec 2026
 03:28:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261016-ath10k-series-v1-send-v1-0-c847697b3558@nagashi.ma>
 <20261016-ath10k-series-v1-send-v1-3-c847697b3558@nagashi.ma> <20261121202416.841461-1-mick@yoxcu.de>
In-Reply-To: <20261121202416.841461-1-mick@yoxcu.de>
From: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Date: Wed, 9 Dec 2026 20:27:56 +0900
X-Gm-Features: Aa3M54pSchE9knQ9DTR6ARHPvbEY9k_5hT-vFxUpLl79YPctWHGMPBFn5ild1YQ
Message-ID: <CACB3TCK9uCuJ4vJgu19-c6fnH77EU4mq7OD8saqQ5MmHv8e4FA@mail.gmail.com>
Subject: Re: [PATCH ath-next 3/3] wifi: ath10k: bring down a station vdev that
 never came up
To: Michael Auer <mick@yoxcu.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	linux-wireless@vger.kernel.org, ath10k@lists.infradead.org, 
	linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Fabricio Akio <fabricioakio@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_032826_741739_D87B10D3 
X-CRM114-Status: GOOD (  11.03  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

On Sat, Nov 21, 2026 at 9:24 PM Michael Auer wrote:
> Aborting a connect before association (Station.Disconnect right after
> Network.Connect in iwd) now logs "down (never up)" after the vdev
> stop. In the 20 minutes of suspend after it, the modem was in sleep
> 77 % of the time. Without a fix it never slept after such an abort
> (0 %, the phone drew 103 to 205 mA in suspend instead of about
> 20 mA).
>
> Tested-by: Michael Auer <mick@yoxcu.de> # OnePlus 6 (WCN3990)

Thank you for testing, and sorry for the late reply. I had only looked
at reconnect times, so the suspend numbers are new to me.

I will send v2 soon. It drops 1/3 (the PMF fix moves into
firmware-5.bin, as Loic suggested) and is rebased on current ath-next,
where ath10k_bss_disassoc() now resets TXBF before the down
(0517d60096ee, Orel Fichman). v2 keeps your Tested-by on both patches
(2/3 and 3/3, which become 1/2 and 2/2). Their code did not change;
the rebase only moved the context of 2/3 after the new TXBF reset.

> Normal disconnects still keep the modem awake on this phone until the
> next connect (0 % modem sleep in the same test). As your cover letter
> says, the series does not change them. I have a separate fix for that
> and can send it on top of your series.

Yes, please send it. v2 1/2 also changes ath10k_bss_disassoc() (no
down for a vdev that is not up), so please base your fix on v2.

I worked this out with Claude (AI), and AI helped me write the English.

Thanks,
Shunsuke Nagashima

