Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377313;
	b=hAYXMbsgAfmVPGkuMqQiqUumYQg/bTQQaiH2CqnwaG1/utNrM/Szqq598fcOoXgl6PP5
	 Iuq1qJ3rDeO41pY3849EnGDXsZTbSNkIHhRmcgyIX8hZhBCTJC+9A6+JU9rOM8jzwbPHo
	 geJ8iieh8bNNXRQvx67XKmjRfC5sR8CSVsc2XBekGZIxxr21Iuw3C+TrQcRGezpEQzCkd
	 4twb6tm6BD5xp+21wnWxXsVpjFwbYKp3QhZfy8JsuNXFb/UC3huaXHK9kVbaYfqArPzMC
	 anqLMdF96zpLlafCDN/yKEJWPBGI/U6wMw3LdYH9z/20+KD+P11k8yEvalZHgL/wTsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377313;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CUjZ9DE8m88n+X6nTBrvxR0MKDoEEAh/GtyPtWhCZBM=;
	b=xJHYqUY6y2aICtgq6JK4XKpTTkUYocExLUmwl4HLr4zaa/daormI7ShW2w4i6hLtPUee
	 GNEukvvpGm0Dg5bG/xuM7WvXwoYGK2xXNNMdpkhzeZ5RH4RCUwzTl7lFncrvvVtPy8hic
	 iokYmoRysf35YUe3gYJae+FRiurQUBNBTdSnMWdxsYPhsWFjDqz2VbW5gsYSrBa94Ysey
	 84JJ9I3P+myPljIP5h50tVHfzj1fg7RkdAuJpAc5VvSDN+vlKghM5LXjbqagtuKbPTBJR
	 PixJA2ssnD5W8/J9oHdxNWkWHW+gaS2ox3DZ6bsXw0iWLGIVCLFnsXQ8qKtCG+yqpmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=lail54Fg;
	arc=none smtp.remote-ip=91.218.175.251
Received: from mta0.migadu.com (out-251.mta0.migadu.com [91.218.175.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57D7606A32C
	for <workflows@vger.kernel.org>; Fri,  4 Dec 2026 09:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C57D7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=lail54Fg
X-Envelope-To: workflows@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GUalK1uM8FxSKT+1NZ13P/kin5Otz7VR0aWz7s1GRF4=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796377309; v=1; x=1796982109;
 b=lail54FgBIwf1XnUSxQebsyi82XxI0NxwH0ThM4X8+QIpDI7Sl/X+IgEXAQMdwdfS2YqcawG
 YeOjmD92uqH00bHywx6j+6cM6Nu5RftKGgFTXaWQckpl1TEovJA7zsX7ftosNVEJh6MhI+oDfor
 vPqwf5TmMxcXhLWVE9ZBPkAC+kk5lyrJFZl+ddpgxiz2xEP/py1PkNjo6AVAyu+6OWXuQJOOSZ/
 wvMBAfvnaNgvyatXgsG3ubB1OerUIziAG3hFupGKYYH8yxQe3q0yDty7mSZ+fBPjn6MtN3yT14j
 Lsq81diufTfhiywzBhlwpW4MwWgh080STtA+shEowTLSA==
X-Envelope-To: workflows@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4089de405a16d5e6;
	Fri, 04 Dec 2026 09:41:49 +0000
X-Mizu-Trace-ID: 4089de405a16d5e6
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 17:41:44 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Jonathan Corbet <corbet@lwn.net>
Cc: Weijie Yuan <kernel@wyuan.org>, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] docs: submitting-patches: use git switch to create
 branches
Message-ID: <axKK2I-E96FJr73A@wyuan.org>
References: <ardqGdjnd7kC1B-E@wyuan.org>
 <87qzfza1v9.fsf@trenco.lwn.net>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87qzfza1v9.fsf@trenco.lwn.net>

On Wed, Dec 02, 2026 at 01:01:14PM -0700, Jonathan Corbet wrote:
> Weijie Yuan <kernel@wyuan.org> writes:
> 
> > From: Weijie Yuan <wy@wyuan.org>
> >
> > Git has been promoting "git switch" since git.git commit 328c6cb853d7
> > (doc: promote "git switch"), and the command is no longer experimental
> > as of Git 2.51.0.
> >
> > Suggested-by: Nguyen Duc Thinh <ducthinh100812@gmail.com>
> > Signed-off-by: Weijie Yuan <wy@wyuan.org>
> > ---
> >  Documentation/process/submitting-patches.rst | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)

[...]

> I found this languishing in my docs folder ... applied now, apologies
> for the delay.

Thanks, Jon!

I fully understand that how a small patch like this could get lost in
all the list traffic. I'd nearly forgotten about it myself until you
brought it up ;-).

Thanks.
