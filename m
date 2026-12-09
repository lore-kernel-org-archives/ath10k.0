Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1AA606A335
	for <ath10k@archiver.kernel.org>; Wed,  9 Dec 2026 11:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ntqIl6XL;
	dkim=pass (2048-bit key) header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=NF1GLLAA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cQ5y+Y58EMz8g9wxh21KuZ2YbEgwLhyz3lDu/ihXVoU=; b=ntqIl6XLU2ZBKpHRmg2cBZvpE/
	6cORAtguwDh2IqeJBcukDsFWep2acNz3TNqXt7UqHsm1elyYv6jM0JT/1wSVmpnRWL57w4c60UPpE
	z0cDqxdqFCIGBFk8wsgmPwr6hwBkgYvl77VzK7F3o503Ygk+c3AOPfVoyvIO4J29HioqrSmP/qEj3
	vk3JLz87aShPraY0t8ayKk1NsryF6NqrrYEKFqK9T0kHtpXjUyaggU7UBOuEy1BZ0aCTNEHLhgEA5
	3Yxs3O8+oEetSBDgFGH9YBPbBbZGEmiR1sSpcOWhh9fw48o8Cu/S89EaOWcbKNR4ko4LUeq+kKFrr
	xn6X3eiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFmW-0000000Bmsm-3viH;
	Wed, 09 Dec 2026 11:24:20 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFmO-0000000Bmn5-0hV0
	for ath10k@lists.infradead.org;
	Wed, 09 Dec 2026 11:24:19 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c525b413cceso116624466b.1
        for <ath10k@lists.infradead.org>; Wed, 09 Dec 2026 03:24:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796815448; cv=none;
        d=google.com; s=arc-20260327;
        b=XY8+V+yu6RE66RHhJd8SIFdLPYVoDchh77zbLiJwQoJGEAGpVduhTK4/3kMWtFyHI8
         MYOCpK8bMSJNa41sKZINcgfjNKMoMuhYAwAMHnXum6u972Kywi/Ld/+81YQTR6x8JXtW
         DPekr7z7GxOB3t0PwgT4WtAF0MmgSGVJHAxwiOZvwbRX86/uAg/CG2+RSVAfrHms07MU
         dd0jpNAx9PRzf/C9813lb9dbBusmFTUjksUWZ+PijLwnOSe9Nztv265bHBLF3BOa+nHW
         YpkQu0nU8rZ49DScaMBp/uJZHRLV/n0QaKa1iwx7+mgonV08a5woja2mQ+I/4nYeepls
         eOIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=cQ5y+Y58EMz8g9wxh21KuZ2YbEgwLhyz3lDu/ihXVoU=;
        fh=i2UgnlErR5b+S/YBEAWLPLHPc1Q4Bk8b5Wong99TG1M=;
        b=SmVMk4a8ZI7LNnXwPcWt28Qf+qmbz5S1Mot0yHU/8s4+K49xH7c8DQT6d6L5qeXcXU
         Js5wP4Hgv7kboU49VVSXUcIZo4wRk1Gbs9E8EKgAsAGJpq9FS0g6zg2hgI3RaJTViw4e
         P1XUyX8/GhIr7gQEp3oYEd/Syk6HyEAfPOLCF2pbJ6x8/FgnZh0/0Q0Od4msURUEkYGL
         Lm5g43lcj5/XkzpsS7ntHq3ab67Ftm/ORWOrdgtErduU3BVvdZVmUqK+vMO2sF2lW9OJ
         8ovWlqbSNO/Y4E7b81WEfZffL0wplRMHC8AzEub5h6xNOr5RsBMYKAjlGE9RZwKgyJ5/
         KeaQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nagashi.ma; s=ggle-ngsma; t=1796815448; x=1797420248; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQ5y+Y58EMz8g9wxh21KuZ2YbEgwLhyz3lDu/ihXVoU=;
        b=NF1GLLAAoGfqVAGdLJtR3tJ7glNpdFIQ1gjRZEKdTvZaiepzS5ktdyx2eE2+DY/GZl
         7lpBCt4AvFcuwXx7uBmztfP58xbR33z0vmCoW/uk74EwekZ70+PMGd7S+JC8JBWAMs3Q
         zr0WRJqJSguF4McwOR+I3VLcDeWZCQMqK7T1924LtR0HvkFv8zk7AHVCUkoUYleutIQl
         rwOXjNqo8J4tGtX786tci9kmu2DitoRkJfv8Ry+8cdrU9GpiJP1UYq2iMz0LvWKjI2Bg
         h03rJJhHobXv82GB1onJsxSzPG0a4qbhn3bLEcAUJmVqnVZAy7r55SIUD7DRfQiujBEe
         0ebw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815448; x=1797420248;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cQ5y+Y58EMz8g9wxh21KuZ2YbEgwLhyz3lDu/ihXVoU=;
        b=ZFJgOpDvOJzcmC7CiVSoeM3Jq/Ic1iy8N4KYXNobkDFYIhhgnp4ldIjbvKv47a3BPP
         OP1OKSduxGsDNBcW48on4haMjog7dQdzkBM6IFJvMT2iZHhmj1jRmaeLi7/BOnCwUZ5A
         B5vrY4lis0jqjTzrlTgFkstPg5zNeDpsxI74mAixMKGS31qhys5pq3TSG/MtgRcM892m
         ASGCmIHJOKTmGmQb796UMu8926+rjFja+XsNcq1NBV1P+HUl5ncvEY+p7uCsA1QwKNb5
         PugRTFr70aM5O/jsl4rmt36u/N6jTsf8TKgDaMETR4rPLnbexleT/Afd65bCWe7vYDVo
         1Nsw==
X-Forwarded-Encrypted: i=1; AL+hErGz2RBk2nN1tTQkua1ymehRznxqtcy5BlBZmCNJWO72N1gB1WV588EDuWzAKfnrFCqnz5wpIxA=@lists.infradead.org
X-Gm-Message-State: AB4q+uFSrGwrHHPULPkLLA+wtAjzTQ9++kS7rseHIBd2ah3YgSwS0ZEs
	7YhduAXFCCvKo8QDTCeiKNMn3GCc0zI21byZUZ8kUAhxflh5b00GGFj51SGJ2GGw4zHrWSvXOFg
	NSjUeJ3o+GqfSIwlrdaTc0MA+sNwboDnL8+cx0BzA
X-Gm-Gg: AZFdTZfmmSkUL3ORESd/NQJVXDmQQbLdvXUhj9uAqrjb8jktxPmJqozy3bYKWWnwLrF
	1BBCmaYDaW7eET4rgzcMBAFF3Rf+AbsvB05l42M/oGmgxQu6P3GX8u1sgiT8tpowsKGHQIpfnco
	67NTtYozZrdoZeW5W63vBr17q0mkovhNQKrAAN98TQSzkvcborhzP+o/0JsbfXnmuSToTkd8tpU
	K9Yj7OZuFvKvA38+oM4fMRmm9DRsbGMdcUNQfOehBKeG6vvOk5TMzeTbW89oACRs5SFx96PP3eh
	LffGVic+xql98cxiZJjzkqUBeM8jMzVTjx49IQpg5flC4daInaTlk2r93J78iHcsvaTll3eHfLK
	y+6DuO+TnaOfAYL0tl8aR2oqRcgOim+9BN4Cvgq1E43jLqspb2QGMytQAQhQQdFqkWSWepGNHsO
	VyhyC9Pj6uE/fx2LHPrRO9SRjQwm7Cp4nptyUMD24JascCzvkK6UlqEw==
X-Received: by 2002:a17:906:9949:b0:c55:53cc:a873 with SMTP id
 a640c23a62f3a-c55965f799emr138285366b.38.1796815447707; Wed, 09 Dec 2026
 03:24:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261016-ath10k-series-v1-send-v1-0-c847697b3558@nagashi.ma>
 <20261016-ath10k-series-v1-send-v1-1-c847697b3558@nagashi.ma>
 <CAFEp6-2xY_gM=FRUp3R30TZ-NgT=-eYnyz_BPE0vxEenv+202w@mail.gmail.com>
 <CACB3TCKq--tdL6j+uGR_dxGdy-gHxQhY8p0h6xxqi_4Fd3VEOQ@mail.gmail.com>
 <c45bdcae-63da-4552-9e35-59ec6a71621a@gmail.com> <CAFEp6-36Fc15uDWSR=v+xCMhERbkhggZOBoEFTF7pAcRLz_vFw@mail.gmail.com>
 <CACB3TC+NVYPbNKeOu9aAnRaCUTTon4PAO+kp_QbLqL6qd37aeA@mail.gmail.com>
 <CAFEp6-0AJ3uGn0pR7y7+PLhjf6AMYb2aBvPpq9J3QFRk9XJv1Q@mail.gmail.com>
 <CACB3TCKw=BCtRpJQ6N=moO+qpVu-Zd+J8LfV6S8pX1JiKS5+7w@mail.gmail.com> <07b8af3b-53f5-4ad1-a9c8-f87ae90ac188@ixit.cz>
In-Reply-To: <07b8af3b-53f5-4ad1-a9c8-f87ae90ac188@ixit.cz>
From: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Date: Wed, 9 Dec 2026 20:23:39 +0900
X-Gm-Features: Aa3M54qBhFDtUF56hTUDCkbIL5-IBZpZ7-L9JJVNj4cZTIyaUQkhIqkGDM-PuG0
Message-ID: <CACB3TCJJUMYsy=npEtv6ZHb43YpwRtSWVUVesDHN91ZK3GJXtQ@mail.gmail.com>
Subject: Re: [PATCH ath-next 1/3] wifi: ath10k: set the PMF peer flag on WCN3990
To: David Heidelberg <david@ixit.cz>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, "Conn O'Griofa" <connogriofa@gmail.com>, 
	Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org, 
	ath10k@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Fabricio Akio <fabricioakio@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_032412_274249_88DC1AB0 
X-CRM114-Status: GOOD (  10.89  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On Tue, Dec 8, 2026 at 6:13 PM David Heidelberg wrote:
> Your patchset is applied on sdm845-next [1], in meantime I tested
> Pixel 3, SHIFT 6MQ, OnePlus 6 / 6T. I guess we can assume it's safe
> to enable across the sdm845 grade HW.
>
> [1] https://codeberg.org/sdm845/linux

Thank you for testing on all four phones.

As in [2], I withdrew this patch (1/3): as Loic suggested, the PMF fix
goes into firmware-5.bin as the mfp-support bit instead, and the
qcm2290 file is on the ath10k list [3]. v2 of 2/3 and 3/3 will not
include 1/3, so once sdm845-next moves to v2, PMF needs the bit.

For the shared hw1.0 firmware-5.bin, Loic asked for a test with
WLAN.HL.2.0-01387, the wlanmdsp linux-firmware ships with it [4].
So, a few questions:

- Which WLAN.HL firmware does each phone run? dmesg shows it in the
  "qmi fw_version ... fw_build_id QC_IMAGE_VERSION_STRING=WLAN.HL..."
  line.
- sdm845-next carries 1/3, so I guess PMF was on through the driver
  flag. Or did the phones also load a firmware-5.bin with the bit
  ("mfp" in the dmesg features line)?
- WHENCE links the SHIFT axolotl wlanmdsp to 01387. If your SHIFT 6MQ
  runs it, could you test the shared file with the bit, on a kernel
  without 1/3? Steps 1, 3 and 4 of my test procedure [5] apply, with
  ath10k/WCN3990/hw1.0/firmware-5.bin in place of the qcm2290 file.
  The file is your 4 November change with the stock timestamp kept:

    ath10k-fwencoder --modify --timestamp=1539237028 \
        --features=wowlan,mgmt-tx-by-ref,non-bmi,mfp-support \
        firmware-5.bin

  md5sum 7218bcced78fedb354472ea6c6510539. With the stock file, dmesg
  shows (crc32 b3d4b790):

    features wowlan,mgmt-tx-by-reference,non-bmi

  and with this file (crc32 eda01cc5):

    features wowlan,mfp,mgmt-tx-by-reference,non-bmi

[2] https://lists.infradead.org/pipermail/ath10k/2026-November/017439.html
[3] https://lists.infradead.org/pipermail/ath10k/2026-November/017492.html
[4] https://lists.infradead.org/pipermail/ath10k/2026-November/017445.html
[5] https://lists.infradead.org/pipermail/ath10k/2026-November/017446.html

I worked this out with Claude (AI), and AI helped me write the English.

Thanks,
Shunsuke Nagashima

