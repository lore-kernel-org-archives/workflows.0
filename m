Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050369;
	b=W6ykiNVxOPkKoLRHNTllR/I4agGT5Ax13yiStzD6lZ7CocOheexfujgJM2cfCDhseLeI
	 bqjyDWpcJs3kUPfVgBhP1wu60c2y+mfdIFwIy5QoNRvh16OVvLSlExgL3awkPwBplgH7s
	 Xf29MRJFdN1RbmJ+ZEOLmRoguk1yfwBspSGOFsElYt3nFTN0ADjD5CPvhbECRV14YXrZE
	 8mJ/RgNP3o14c//SJKB4bwp5Kte9TDSLweMXcZotJX4EfrAal7DgYTb6laf9WgMd6+qMm
	 C1y0dETgCHNawOvlmo0NlwDs5QQO1LnRuCAsHB9CeTbyuE3nVMCN7qODNYegq8j/Ppg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050369;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=K3/JvP08CCJG2TgA7zdkeolMxFXvxrf36VLWcc9x/R0=;
	b=GrTiqXtLtr/pvNvaVOBmBxUN+4vTkgQsmxY90VUInBSndW10PSQAcfWw5xgcI2BapOvC
	 Xv1A/zbydRtfjLLcofWIGHvJ5DUKAHT+hhULpGUfzI3I3RxHqK5nqE8cYUgLJk5Sz8xQC
	 EYfNFxthHGLFcglVmE9DRqhzIxJ+IyMe/N3U77FarR1AUpuCLY0NM747xTqR9wCWq/gdH
	 ViEWUlo5dVULirhiDnQACh/tJVLdzXVY0rtADe1JG7r0AQ2KG9qyEk3Vz5C/ROgwuYInM
	 +y/zQNoOzxfiVnYfzAgFlpzLv8cO6rp0a7lLVmZCU2fYq6Ekue8ixKr3FwwClPQJlIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWAfj3v2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD74B606A31C;
	Mon, 30 Nov 2026 14:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWAfj3v2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D816C1F00896;
	Mon, 30 Nov 2026 14:52:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050369;
	bh=K3/JvP08CCJG2TgA7zdkeolMxFXvxrf36VLWcc9x/R0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UWAfj3v2QTThRMZkgAzec6nL4X3mLV8o44MkbnC1EBJ/lFqpt+obLgKtlvd/wjzKY
	 RDeuU/dlaJSftKIYjbT/3oM67yyEvtIrg7aijlt8Xz030KGraQCDEwC8VgVGYfeLzl
	 7n6zGbjbkuwldZPFK/ql7WqrA9dkcvw+yMBttgXQhh7sF3dE0/KMAnA9Z3mltw00RB
	 Z56Jb5qFpWTVFy7aFpUzCRJhDf/zjjuN6uPW3sAF81+ZXKQ5kD7mHlBx5S8gyO3JCv
	 GvjWqB71qH195dSnUhIE73n0lwk4RSmdYuSMGCTqSaOaJfWCq07eCBWF6tKiUmV1dk
	 jHmjkbpOx5WqA==
Date: Mon, 30 Nov 2026 16:52:45 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Willy Tarreau <w@1wt.eu>, Borislav Petkov <bp@alien8.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Mark Brown <broonie@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Marc Zyngier <maz@kernel.org>, Eric Dumazet <edumazet@google.com>,
	Hans de Goede <hansg@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
	Jonathan Cameron <jic23@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Theodore Ts'o <tytso@mit.edu>,
	Security Officers <security@kernel.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs
 and a cover letter
Message-ID: <20261130145245.GC31440@unreal>
References: <awlR9pQUjodcLjZK@gremlin>
 <20261127133756.455469-1-sashal@kernel.org>
 <awmJ2c87NSDjtSwp@gremlin>
 <20261127143124.1039470-1-sashal@kernel.org>
 <awmU4L01OH9kWEVv@gremlin>
 <20261127153902.1320179-1-sashal@kernel.org>
 <awmrvCPm6ZI7Yd7_@gremlin>
 <20261127165951.1741013-1-sashal@kernel.org>
 <aw1q05t0GOw_v9kt@gremlin>
 <aw2Kb9LzRwYzTn4N@laps>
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
In-Reply-To: <aw2Kb9LzRwYzTn4N@laps>

On Mon, Nov 30, 2026 at 09:38:39AM -0500, Sasha Levin wrote:
> On Mon, Nov 30, 2026 at 12:40:31PM +0000, Lorenzo Stoakes (ARM) wrote:
> > (Sigh, I guess I got dragged back into this... maybe I'll regret it :)

<...>

> > You're adding more work by doing that, also where we want cover letters for >1
> > patch, you're now making the _key_ means of getting a gist of the series
> > actively worse.
> > 
> > So again, please, don't do that.
> 
> Cool, if there's a strong objection to the cover letter approach, let's figure
> out some other way to make it better.

Somehow, we survived the pre-AI era without long cover letters for
individual patches or even entire series. I wonder why that should
be different in the AI era.

I think we can all agree on the following:
1. Less text is better.
2. No to AI prose, but yes to a function ladder.
3. Don't hide basic information.

Even these three items will significantly improve our lives. We can tailor
additional guidelines later.

Thanks

> 
> -- 
> Thanks,
> Sasha
> 
