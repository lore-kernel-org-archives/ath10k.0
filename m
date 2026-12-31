Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A76606A31F
	for <ath10k@archiver.kernel.org>; Thu, 31 Dec 2026 11:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p0dJU19s;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=planestimations.com header.i=@planestimations.com header.a=rsa-sha256 header.s=202505 header.b=LIKlCpAq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Date:Content-Transfer-Encoding:Subject:To:From:List-Unsubscribe-Post:
	Message-ID:In-Reply-To:References:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Owner; bh=cdItCCxlZ7ScgE+GN6PH/hW8Jox1nm7Dr5nNP4GM/tQ=; b=p0dJU19sdEaATO
	JTNnQC4tCexJ1pnlCF+I4fzRHy2R6xvfHIMYa2OE/1uQkL0f9YCEtnP19hNtsBrt4HykTl7HNaAIC
	7wK8gEGkeC7kouaFbohtxYEU+EuVAog+wMTlM/99XdqmMG+rgLj1zf/akkNMF8fl0kJ2Tho4djbaN
	T41vMsCms7nC1Xe0C4TcWfvXW/aQuRjY01wm8nxgNslHDjIQaifgx2Fp0GP2cCi5UbeS4lBM52vSX
	IUflhIBe0p6NNBlIt2FXFuR2/T8AlAOLUP7RXPU4J0sBrv7DNPIRAITCEugLCIRXZvbcntn4bPKQd
	Y5nBkbMKWQnph7h4ma8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjEDY-000000002Zm-2DRs;
	Thu, 31 Dec 2026 11:21:12 +0000
Received: from mail.planestimations.com ([45.92.8.66])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjEDV-000000002ZI-0WQK
	for ath10k@lists.infradead.org;
	Thu, 31 Dec 2026 11:21:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=planestimations.com;
	s=202505; t=1798716064;
	bh=cdItCCxlZ7ScgE+GN6PH/hW8Jox1nm7Dr5nNP4GM/tQ=;
	h=References:In-Reply-To:From:To:Subject:List-Unsubscribe:Date:
	 From;
	b=LIKlCpAqYiw4N2HRsvMfTRdg2e0NRbW8mnx2eYlzh2Xw1CK10mQZYu+hPqIWEtuYI
	 WvQqOXWajtOjlDRS5rtJ0nJ3JLcHBw1TtoGsK36rjCDH+PrsXZbcJ0eLmTZKvJcg4K
	 FtfTrwmHsbQs+aAdTV76jA1Xkokbk2UFeZWLXfZwgAyzS1AyKeZe0VPifHbe+hHJXC
	 /R1P2FVv8LYFeL++uoToSejyYwLUelcKVQs8XC7tgOQwQN4Vy42NDSSSVf65tFsiWu
	 igoNJHn1MIWFLfir4ZOUlNX9nNIbfb2FmZPKuINMqa4i/cV9sYgWjve9u+FIN7qbhx
	 tJHRgEh/OzFQA==
Received: from ip-172-31-21-25.ec2.internal (ec2-54-234-123-188.compute-1.amazonaws.com [54.234.123.188])
	by mail.planestimations.com (Postfix) with ESMTPSA id 570445012D3
	for <ath10k@lists.infradead.org>; Thu, 31 Dec 2026 12:21:04 +0100 (CET)
References: <3d350336-cd83-44d8-85df-f4ba85b70267@planestimations.com>
 <c30de7b6-eedd-429c-ae24-85ca238e86d8@planestimations.com>
 <b215ca80-a08f-42d2-80e7-5383e5d947a4@planestimations.com>
In-Reply-To: <3d350336-cd83-44d8-85df-f4ba85b70267@planestimations.com>
Message-ID: <dd1f3254-6762-43f4-9688-c741902eaa85@planestimations.com>
List-Unsubscribe-Post: List-Unsubscribe=One-Click
From: Jane Wells <jw@planestimations.com>
To: ath10k@lists.infradead.org
Subject: Accurate CSI Cost Estimates for Your Builds
Content-Transfer-Encoding: quoted-printable
Date: Thu, 31 Dec 2026 11:21:04 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_032109_330561_66B1F79E 
X-CRM114-Status: GOOD (  10.11  )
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
X-Spam-Status: No, score=-1.8 required=3.0 tests=BAYES_20,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey there,

Just a quick note=E2=80=94we currently have some availability =
for cost estimating work this week.

If you=E2=80=99re planning tenders, we=
 can help with fast turnaround.

Let me know if you'd like to get started.

Regards,

Jane Wells | Sales Representative
Plan Estimating

Click Here to Unsubscribe

On Tue, 24 Nov 2026 at 16:17, Jane Wells =
<jw@planestimations.com> wrote:
> Hello ,
>
> I wanted to send a quick =
example of our estimating output.
>
> We recently completed a detailed CSI =
takeoff covering multi-trade scope projects with structured cost breakdowns=
.
>
> If interested, I can share a similar sample tailored to your work =
scope.
>
> Should I send that?
>
> Regards,
>
> Jane Wells | Sales =
Representative
> Plan Estimating
>
> Click Here to Unsubscribe
>
> On Tue, 27 Oct 2026 at 16:16, Jane Wells <jw@planestimations.com> wrote:
>> Hello ,
>>
>> Just circling back in case my previous email got buried.
>>
>> We support contractors with fast takeoffs to help save estimating =
time.
>>
>> If helpful, I can provide a sample estimate so you can evaluate=
.
>>
>> Feel free to reply if you=E2=80=99d like to take a look.
>>
>> Best,
>>
>> Jane Wells | Sales Representative
>> Plan Estimating
>>
>> Click Here to Unsubscribe
>>
>> On Mon, 28 Sep 2026 at 23:48, Jane Wells=
 <jw@planestimations.com> wrote:
>>> We focus on detailed CSI estimating =
solutions for developers working across residential projects.
>>>
>>> Each estimate comes with complete material breakdowns and clear trade =
separation to support better bidding.
>>>
>>> Let me know if you=E2=80=99d =
like to see an example or schedule a short discussion.
>>>
>>> Jane Wells | Sales Representative
>>> Plan Estimating
>>>
>>> Click Here to Unsubscribe

