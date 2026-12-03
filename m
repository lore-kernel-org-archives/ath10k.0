Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED5A606A32C
	for <ath10k@archiver.kernel.org>; Thu,  3 Dec 2026 17:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SHTgidph;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pO+kjiyB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WdJi7gr11tM80OkmKE/9RMgsQAzJsOUAcgn6KvltY48=; b=SHTgidphgaCxsI
	c0yNSV5j53YbhAwtiwiqp1ZcQRTBSBzNLJr1Jtg845KhhFam0IV4tC+tQtMy9H/pyoHoh9hG+L+Dz
	NjB5BpouseEA0RJt1bQK3+qIfLT+S5LzB0ctCcNukdAvSdBa3E1Z3Rd+RW/VQ06weDPyTBz/ARzY1
	Gt79Wtkmr4gztvp3tl3c1219rTo0VAXYlDsSt9LjF/A0wTFUNTnSn4gBVO71D5L8Ij59pUCRH58Ss
	YcQSDC+7dNROPw+AgoSOKKGFQJ77rsAZ1AOXUX8QVmzSJFhGa29Cj3KyUWQ/EzN5Lwt9RK9LBl5Qf
	EXPi183HbPUfXbyvh3WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAxd-0000000FUyR-1pWo;
	Thu, 03 Dec 2026 17:51:13 +0000
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAxa-0000000FUy6-2Lqv
	for ath10k@lists.infradead.org;
	Thu, 03 Dec 2026 17:51:11 +0000
Received: by mail-lj1-x22c.google.com with SMTP id 38308e7fff4ca-3ab3b29a1d4so349441fa.1
        for <ath10k@lists.infradead.org>; Thu, 03 Dec 2026 09:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796320268; x=1796925068; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdJi7gr11tM80OkmKE/9RMgsQAzJsOUAcgn6KvltY48=;
        b=pO+kjiyBK08QQDK7ZTQuwm4mr0rwo8ew9esFLgd6JTuFj2wRc3rtCMHT2QdSoHJdST
         daqjPDaauobDkeV/5ts2G7FBiguX6n4OcqMb5G3N0jTc2rvIc5Yx7KnbtCftKLEFG6z6
         UIf3hUKOFqMEJcr8cgLyOKWkqZi/MR9Dcp54VR15PIQHOSQFp93NM631ceVRTUXJ6Lf3
         B+MhL3EIiEzkJq8ftQAkM4tTQHsCX/v859owtmbyV19p1dZEfo8n2NWCHOw4+S4zVqBz
         eqO/5ST3iUCFvR5RAVhI856IzG8Mwv0Biy7LpyQI0L7BnaS2Edh05kslBYVnwV0Qz5Ld
         aKDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320268; x=1796925068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WdJi7gr11tM80OkmKE/9RMgsQAzJsOUAcgn6KvltY48=;
        b=pgQ5CmWXiuOa9hUwV7CRoZMDU8gDYXb2/UmvV7RFhCECozs1toYLI+uMcRFT4g2Xjs
         9tgxcQhYHSts7l4jknI5oFSHOyBA3QipGR9lGJl9n7xLPuDD7ePjzGD5jSp3V+gvwA7M
         IDNEsIqkubjHFpNUdiyvo6kba7dmMDiIUOhxymDws1FkYQe469iu0cbN7YZC2R/bg+3q
         HmMjj/QvKsXEUrpHrH/h2IJUCiZlDk5eEedooexEAnjOwQMg+y6XjvT4Wvy+hUL1juDe
         bUD2GCR0xoMA6mv2LtSJqMeE7QG0A7AfJ6xQsDZXChhES6p4MaQmAXKRy8ns6pLqQ8n1
         mT3w==
X-Gm-Message-State: APuU4Z/94PeTs6uolkB3EP0Js4flkMr7HIukOCeO/nxcOKm/TUq4WxPm
	6KG/XMihyp62bOmlFu+ipN81nexOlG2l1zhQOqsVvh9xS+VFANH/92Zqdq8+PoAp
X-Gm-Gg: AZFdTZcb5ibAVl4WJ0I7NsX4yBHqcRDrkCSOQyVu3jIpLjmYh4bBSMpognBM5GaJVlU
	qUpk6FfNm0eB2tvFFw3gmiEUz3JmU6Ch/FbE4AQp++sKkNah+GDW78PwqmFL3iaKQVbHt8reMNZ
	GyAHNWLPOMrQ9DeY+rqnlHCzeq6wSAE1DYaS2GeiiXynUJdFmaplFeGFR56Ecjnh5VraSPJXPex
	Se1j9Wz0xz+Dwvud6iqjfO33Y/xT44OkOnVqsYKBhsKOOqL/g2W71raEnAhPIYOGVKXxyaMij0l
	3LdihkZkTt99AmuGGybSgJQwLuhSRGHMWGDZLGS4W6OJaCfXnfr/ERmtjKBC3viGHQ76h0nnXXC
	dC54mLwcYTnfGZR1QDEHr7KrZYj+zizEOZxulRhuK+swFKD2CHK+1ndb1hrXTXIiu9/8pJlHdOc
	RZAnoUnNImSZ1lDLIohkjH2HGuTH3NPfqZAhOYKTeEDH4Oj1Uz/9OPnzpiiWr2ukYPZ/cHg9XKB
	Rp/LxPtKkt123q3k80KeNVF6xLqHpX0yHVY02A+WGRu2+PkWyr01t1eyac3Lmp7j13HREDCcT7q
	IjxCNCT3OIPPL7uknUXqL+V3sh3OIX2o0A8CwvqmxQy9X8l3fREmjndIZCrTLW7WefKjTpkliFY
	LRbWPJzQyxYkZP8E32vLuTb85h1ThVMNU0WI3O76fogy/+BIW6r2BAd9ZyvyaV7UuI8xfgTnFVJ
	7JJTYm94IZ1T9Od/ZFynHRXWIuoSPyS93y
X-Received: by 2002:a05:6512:a8e:b0:5c3:3a8b:9df with SMTP id 2adb3069b0e04-5c33a8b0ce5mr6659409e87.32.1796320267547;
        Thu, 03 Dec 2026 09:51:07 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c344217ceasm4731157e87.44.2026.12.03.09.51.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:51:07 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath10k@lists.infradead.org,
	David Heidelberg <david@ixit.cz>
Subject: Re: ath10k-firmware: WCN3990 hw1.0: Add board file for Lenovo S5 Pro
Date: Thu,  3 Dec 2026 19:51:03 +0200
Message-ID: <20261203175103.3634786-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261020205949.1215969-1-gabin278@gmail.com>
References: <20261020205949.1215969-1-gabin278@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_095110_613209_C285921F 
X-CRM114-Status: UNSURE (   6.34  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.5 (+)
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jeff,

Gentle ping on this board file. Is anything missing from the
submission, or is it just waiting for the next batch?

Thanks,
Andrey

