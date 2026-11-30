Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8404606A31C
	for <ath10k@archiver.kernel.org>; Mon, 30 Nov 2026 10:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0SLx24QS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BIkxjPl/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1x2FVOhNg/BRn1KQoNl9lrio4zz1N3V6ejHKrq8fBJI=; b=0SLx24QS7jSrkQ
	UieiyzNE6sY3P2NfFlfkshETZTEgzG95U8Q89SPKueL4SBD2FKansFDeFvlfpJTDYiN2TrxCBrIB1
	Tl13kzzt5hT19/dpXiuw8zA6ycF+Kr4UWWfSA0+DtiMIRFouTLTXQUStwa7QsZSLYCp9xPW89s+6b
	SQPnO2/fVuogdUNriZrvY+soIGxjp0qpOUSqqcS+vmykVkBrZrDwRgZdVoBPGvjBlebmvcchTeFeN
	cUF4I4pcKBGpjpFuZD9lotMOY5YM2tAaEDMTokgAobRT2c+1vb+yEGfpiZXeBkBZQqFaP3C1AP+eM
	lmHC7QTXo+xJt2jyd1Ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXz6l-00000004FEx-1GzC;
	Mon, 30 Nov 2026 10:59:43 +0000
Received: from mail-qv1-xf34.google.com ([2607:f8b0:4864:20::f34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXz6f-00000004FDP-0hjn
	for ath10k@lists.infradead.org;
	Mon, 30 Nov 2026 10:59:42 +0000
Received: by mail-qv1-xf34.google.com with SMTP id 6a1803df08f44-9211efaca89so52513256d6.3
        for <ath10k@lists.infradead.org>; Mon, 30 Nov 2026 02:59:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796036375; cv=none;
        d=google.com; s=arc-20260327;
        b=dXd8YhxHucKSgfNOObXp54hbMJtYEW/VWnzekvN2Om9O9gzi6JhYJxrGhJwlzWVZS1
         pX88UEfb6WJ63+Y+FINWWbqSCgIbndzOcEML0K/rm9nU2xSyw6TkeM6xaDHnb7AHVRIS
         FWDAqQzJymL5H9l1WmbfvPjlXMHxf8RcbR7gPbFx5x4X0x5h2BEe2nTCRcghTWHnyHyr
         6w5xDzH2+8o7A+it8WPSU6AYSbVw8bELrudCacgu8od9vNP9ZrSpHKcO7o545FAmLgPG
         w6j/Tnm5nffExBNzqHA2wRJw/OxeOztmdjAirBLeh1+SjTwVj9Y+QmHYXZC19undAX4L
         i3qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1x2FVOhNg/BRn1KQoNl9lrio4zz1N3V6ejHKrq8fBJI=;
        fh=257NU1k7yWpMtvADl0QXIxasDlKNfhRrsESSisMuHik=;
        b=CuVcBoY8Q6TOnWVCL6IPEPtVXq9eXUUxc2/yqhF9LQk1fW/vrBFNeEO0DkzKHUl6+q
         jp5Jr70ItJHUL47RaBsYi+Owm3ZCR3xXcKjYhdFW1oX9gzI3YIofBfRITNYA4ipOgQXV
         3LLyWSC4dKLjNcAwqFSQKTzkToW/JxMKILa9nV7OoLJqWo6RTJLxr4boGxUxGa+iKv4W
         WsX3xJSxxFBrXzSufo95zxDfmHbjPPro7zJ68MQm57LbHd2REFrc1f+gxtnxRJU4d2Ha
         j1aFTn6/pOcDjRkQsA/d52znc3q6eWlkh3qnMw30qS+DWTXLdQVm6IbiXXNZHQCsT2N8
         9p5A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036375; x=1796641175; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1x2FVOhNg/BRn1KQoNl9lrio4zz1N3V6ejHKrq8fBJI=;
        b=BIkxjPl/RtIm/nUvm4a3uSgkgttASkdRKf3FzcDbpunMrJY2fJZRV+23pxSk8So13g
         j7Gy/4M7JcRRcbo12T4hjCWYUDpttTj44JOEpfw2AGBdvLfQqgi+5POTv0qzC4HAQPZY
         I921zAMQ+ct/uPsDHo9/AYowLZAc65rYZUpeCqf2KSyAPJDTRf4IGRvvxql6Pvq0v7G9
         npqE83N2TM/GpB9ZvGprAVq0T2CKYNxJNNzBYTXOBM8p8Oa4kPsmCWKTcLQc9xnFnToM
         Jz3kT1Wf5bnIdtyHEEsq8zOGdsZIwjToPArDEs9OWsYu2d3nYT0IUMKD2oQXslmz3DDJ
         SpKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036375; x=1796641175;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1x2FVOhNg/BRn1KQoNl9lrio4zz1N3V6ejHKrq8fBJI=;
        b=ioaq8/mlVsFc89CLi7AMj1K2+vTU84UArKLY5WaLJ589KZ+oETuDudiyNz+PGWwk7b
         xTgVGMR0XO/DtVgBxW0FSJck3iTW+RxyFApRZM4u3/hMPA+SPltSF6B22ojYE6UjBqXK
         +8XumoiWWvEqtabCBFrqrGBmdOHKeA7gBRip+0Nw2YMeS1PrQk7Xol2Nj8uxuhsWd1pm
         ilrVqrQTc+ijxG42WR+Gls0kv5Yaml4C2gz3MTCF7rtwXlRvBT31WbMGhdLtll+EJCkR
         MWzm+BCZbGG+r4BMnI6g2R7boxTH6Voq7wKjUVXXB/VSynrOn2KB56pWYPQYRuQdtPjE
         xXAg==
X-Gm-Message-State: APuU4Z+xia+EfU881GSjM0NopnoOT6l2xHY+u1w5qWq2+a2UuA4K6thM
	e8g5pVr3gk+OigZYy4fH7Y6bLMogAyJqaSKCzGosoHRb/eJ7d7/izVuyWruIyBif5Vxija7HDJL
	e7awAGteEVfKBC1ZoighqtxJDwnU4RpK/Ng==
X-Gm-Gg: AZFdTZeTXJqs4to/oIuaWGdi6LlH6Qey7DMYa6xksf4lgVVX084aIsDGlezWX3fNU+J
	kB8HTRVfo86JClagplCmbuBaDI3/k2u+kBRvo3ndxBVomkAzS99p+XZPaaii5fabKCM1UUj6M5x
	hFu1t6QGV96HXS2IBXgiljFgEtnurtipJiGUb05hQUqQr8hA/bde7sZrwg2ZIGaxMG5Tz+xXF4x
	Rojj65PtN0DIeuTCo2fJ8JgyHGcZO1C8XQcTWDZHGdNJYmvFIeE496+9EPIfNUfv1mRXj+mRLvS
	8ZzHJhQhHKPVxHn3M7be/HVVJ6reVuviGScgkQ2R9bNv+o3wDdhZLVO+mdsxaPES4eSDxII86o4
	pErc7SBgO4Pm02upMBMCc9Llt7B40jE2MdLcsEA==
X-Received: by 2002:a05:6214:3a86:b0:921:94e4:6456 with SMTP id
 6a1803df08f44-92194e46538mr196249126d6.17.1796036375373; Mon, 30 Nov 2026
 02:59:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CABzKGg0_8QNsRUSPVuqygQVqqHxgXwZjKAbXj8nc1FCBV0=MPg@mail.gmail.com>
In-Reply-To: <CABzKGg0_8QNsRUSPVuqygQVqqHxgXwZjKAbXj8nc1FCBV0=MPg@mail.gmail.com>
From: Morgan Wong <pbodq2@gmail.com>
Date: Mon, 30 Nov 2026 18:59:24 +0800
X-Gm-Features: Aa3M54o_q6q6lI2L8DLxEAtnKmyFlqC-X6OPYA19g9AsS2MIzzGfS6d3RDDRVUE
Message-ID: <CABzKGg0EdhCpdHCC03gofUftRLPQwOBjKKmpSOwFyfC_kjAHGQ@mail.gmail.com>
Subject: Re: [PATCH 1/1] wifi: ath10k: fix missing unlocks of htt stats buffer
 synchronization handler
To: ath10k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_025937_212596_3E4A9982 
X-CRM114-Status: GOOD (  16.17  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please ignore the request of patches. There is nothing wrong with the
original code. I overlooked and made a mistake.
Sorry for bothering you.

Morgan Wong <pbodq2@gmail.com> =E6=96=BC 2026=E5=B9=B411=E6=9C=8829=E6=97=
=A5=E9=80=B1=E6=97=A5 =E4=B8=8B=E5=8D=885:03=E5=AF=AB=E9=81=93=EF=BC=9A
>
> Unbalanced unlocks or repeated locks in the normal path cause kernel
> stall in the long run.
>
> Tested-on: Linksys WHW03 v2 with both radios,
> IPQ4019 (qca4019 hw1.0 with firmware ver 10.4-3.6-00140)
> QCA9886 (qca9888 hw2.0 with firmware ver 10.4-3.9.0.2-00157)
> on Openwrt 25.12.6 (kernel 6.18.60 with built-in mac80211 7.2RC backports=
)
>
> Fixes: cec17c382140 ("ath10k: add per peer htt tx stats support for 10.4"=
)
> Link: https://lore.kernel.org/all/1475852332-18217-2-git-send-email-akoll=
i@qti.qualcomm.com
> Signed-off-by: Morgan Wong <pbodq2@gmail.com>
> ---
>  drivers/net/wireless/ath/ath10k/htt_rx.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/htt_rx.c
> b/drivers/net/wireless/ath/ath10k/htt_rx.c
> index ab2d373b4750..59b575dd5776 100644
> --- a/drivers/net/wireless/ath/ath10k/htt_rx.c
> +++ b/drivers/net/wireless/ath/ath10k/htt_rx.c
> @@ -3942,7 +3942,7 @@ static void ath10k_htt_fetch_peer_stats(struct ath1=
0k *ar,
>   spin_lock_bh(&ar->data_lock);
>   peer =3D ath10k_peer_find_by_id(ar, peer_id);
>   if (!peer || !peer->sta) {
> - ath10k_warn(ar, "Invalid peer id %d peer stats buffer\n",
> + ath10k_warn(ar, "Invalid peer id %d in peer stats buffer\n",
>      peer_id);
>   goto out;
>   }
> @@ -3965,6 +3965,11 @@ static void ath10k_htt_fetch_peer_stats(struct
> ath10k *ar,
>
>   ath10k_update_per_peer_tx_stats(ar, sta, p_tx_stats);
>   }
> +
> + spin_unlock_bh(&ar->data_lock);
> + rcu_read_unlock();
> +
> + return;
>
>  out:
>   spin_unlock_bh(&ar->data_lock);
> @@ -4017,6 +4022,7 @@ static void ath10k_fetch_10_2_tx_stats(struct
> ath10k *ar, u8 *data)
>
>   ath10k_update_per_peer_tx_stats(ar, sta, p_tx_stats);
>   }
> +
>   spin_unlock_bh(&ar->data_lock);
>   rcu_read_unlock();
>
> --
> 2.56.1



--=20
Regards,

Morgan Wong

