Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB0F606A31A
	for <ath10k@archiver.kernel.org>; Tue,  1 Dec 2026 00:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bhfT/7DK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHttKofK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xFd0/ZhN1MAubN/E7CDUj6L11XwqgPbuqodWqI+8g4s=; b=bhfT/7DK4xqDWC
	zXSl2QWL9vMV1mE/6xvwL/4eh/pndOd0mKJX3K+Zm3Cd4/SX1+syyns60quYsXGmMK3wHWlTbmbQn
	SRoasPE4q70WAo6djfdTYUeoiaDSv3+HgoriNf3DzksxCX8OIqy4uzhAjpoHQTELZRaVo407p0cM7
	XpZEm00rnaR0Yl5gv6kBhexJbcfMZmFk8y9SxZXDpoNzvHzBqVbScTQpwYLZIa/E9Rfa5hzCiVkyO
	lJrBVW9xU7cCPsJtqny5ExvxxQ9dQCmUudX5qJddYSTugqCa6DXiI8zRNNINKPOnMeGiDH+nR6Dga
	HmJMr8UedEXjx4pzKCBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYBRX-000000066Y3-3GT0;
	Tue, 01 Dec 2026 00:09:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYBRW-000000066Xw-1VH5
	for ath10k@lists.infradead.org;
	Tue, 01 Dec 2026 00:09:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B722A60546;
	Tue,  1 Dec 2026 00:09:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 461001F00893;
	Tue,  1 Dec 2026 00:09:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796083797;
	bh=xFd0/ZhN1MAubN/E7CDUj6L11XwqgPbuqodWqI+8g4s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DHttKofKU2Nh/JiaQm+9yxqeCF8TWu8YpDtt48XAChK2bltBwYIsdS5M0+GNxIT4g
	 k+XY+Ul3QVDMKvh+GASobRLlnw7KB1LyOR74hzZGlFNZzjatRiX9XeuMUKDvYe2/ff
	 z6tygcYZQCWw3BpQINoLE1eNfOxKcTaIft34SvIB1nMXTFlijVInklJW+GwHJ2lVwd
	 jghIw0FgBItM96GrUwUR8sL4veGi9gd9/fYeCKcdDJ/adxxAo+Y7Wk1C6ShonnU9hc
	 L/aC1qJbMmQQ8mYM/hZoiJ/KEZq/wqDpk/jgSG3eFGVZ6J+jjf0KMHol5TcH/mtCt8
	 c2vp+eH7Aa/FA==
Message-ID: <8642310e-2859-43c0-8e75-5235c57af7c5@kernel.org>
Date: Mon, 30 Nov 2026 16:09:56 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/1] wifi: ath10k: fix missing unlocks of htt stats buffer
 synchronization handler
To: Morgan Wong <pbodq2@gmail.com>, ath10k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <CABzKGg0_8QNsRUSPVuqygQVqqHxgXwZjKAbXj8nc1FCBV0=MPg@mail.gmail.com>
From: Jeff Johnson <jjohnson@kernel.org>
Content-Language: en-US
In-Reply-To: <CABzKGg0_8QNsRUSPVuqygQVqqHxgXwZjKAbXj8nc1FCBV0=MPg@mail.gmail.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/2026 1:03 AM, Morgan Wong wrote:
> Unbalanced unlocks or repeated locks in the normal path cause kernel
> stall in the long run.
> 
> Tested-on: Linksys WHW03 v2 with both radios,
> IPQ4019 (qca4019 hw1.0 with firmware ver 10.4-3.6-00140)
> QCA9886 (qca9888 hw2.0 with firmware ver 10.4-3.9.0.2-00157)
> on Openwrt 25.12.6 (kernel 6.18.60 with built-in mac80211 7.2RC backports)
> 
> Fixes: cec17c382140 ("ath10k: add per peer htt tx stats support for 10.4")
> Link: https://lore.kernel.org/all/1475852332-18217-2-git-send-email-akolli@qti.qualcomm.com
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
> @@ -3942,7 +3942,7 @@ static void ath10k_htt_fetch_peer_stats(struct ath10k *ar,
>   spin_lock_bh(&ar->data_lock);
>   peer = ath10k_peer_find_by_id(ar, peer_id);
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
pw-bot: reject

