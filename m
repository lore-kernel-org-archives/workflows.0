Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054275;
	b=1A1A4th9l3/qPlyVCKWfxfOEyv/2T+HKePICnQfPpTIH1ApsaKVpW7uf5mbfP+nY40Y+
	 frS+xySYyD4VgcWapQ6spT9F0IdcER7mW2BaLErEIBkpYP0vGE9g8WJ6GDIzw8+Iuc42R
	 THcFnsJwocKgBqARt3PZYUGxwYSshZzjAzf2FZd5BPrat93+hvR+Q7b/qBb8AyKuETY6j
	 E+WOd+CeB8zWoN+aH5aCpdH69IgvuUBBvOMy1opIqAfX9N5czGU+pusn31HrsU1QcIsFy
	 6frpCfCNVVEBHF/QPp55zupJgpzXhaY101/ImFWFSCv0lKwygCWgHHU4FP8tWstcyPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054275;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=O+YFbWTv9qFR1l9dCQ2EI6+F5xCqRwt3j8fKWIcUoFk=;
	b=UVdS8Jy6Un1oMqDMEP2mDSFCTnzYNx4Nuatu+tWFfOcY3DpBpuwsdJgb3BGMFuRO+9VY
	 roRXhsUIbON2XHqI7Tof9N2GXBzWylNUG+Z+5K6SqMNqk+5fVfkMvc5+VgLL4X5GGWTMW
	 qGyTW1B9gbSCvHy/rE26/OpNldLlOTct5hJDMIeqR/Um6jsPJ6gfzUuVCW5Lflu/Wn283
	 zBEwDFzppLmOAu0z5BKK5kQq736eyx9HDj26i5xceRK4ZO4I5jl/TLveiCWkO0/JU4LEO
	 SphK61x6n1DlpyAU7p6zTVV3HI4ngkOgOggxbrBANRVc9tyPpiHV3S5c0UlPo0CfDww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTlzWLVh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DBE606A32F;
	Mon, 30 Nov 2026 15:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTlzWLVh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 166431F008A0;
	Mon, 30 Nov 2026 15:57:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054275;
	bh=O+YFbWTv9qFR1l9dCQ2EI6+F5xCqRwt3j8fKWIcUoFk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QTlzWLVhWYTju56qgAj+qhx2gGi3tkqMZb7lSGmDWQGLEvon7O7GzD6nU9F1xcTrG
	 epYx0kkMPXXCu6KnMm59391+TJ4g3LbsBK7ECspLdehKXNn1JMi/HstYdeyitguXNq
	 prtsBGhMrGK6Ip+GQ8GI76M0QDMmXb7NpqSp4RPecpBTFly2ujMUYm9ZrqNa1YGK8G
	 RWEag78//CVGxo3puSlBZOSM89pdKiSZ8pwl4OILwXWR01kO2UlViiwKnTRiyvvK+8
	 cOcLrmxc4+N8oteTzbqczT0tyqoCPtLv+BH6FGwTEP+mri1QOHa5cc4gqLFDXAMxEa
	 SE3ZxJ6jU73FA==
Date: Mon, 30 Nov 2026 15:57:46 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Leon Romanovsky <leon@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Willy Tarreau <w@1wt.eu>, Mark Brown <broonie@kernel.org>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, Marc Zyngier <maz@kernel.org>, 
	Eric Dumazet <edumazet@google.com>, Hans de Goede <hansg@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
	Jonathan Cameron <jic23@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Theodore Ts'o <tytso@mit.edu>, 
	David Hildenbrand <david@kernel.org>, Security Officers <security@kernel.org>, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs
 and a cover letter
Message-ID: <aw2Y4yftKJiRfAXJ@gremlin>
References: <20261126171926.2766137-1-sashal@kernel.org>
 <20261126171926.2766137-2-sashal@kernel.org>
 <cf3596c6-742e-49c1-a90b-941d300d0b4a@kernel.org>
 <20261127014955.GBawjhw2j2YEUeiG1G@fat_crate.local>
 <awjopqoCJqwChwnF@laps>
 <awlCy3vDs0fKx1ku@gremlin>
 <20261129131317.GI774860@unreal>
 <awwqQQ61mfpfOlmv@laps>
 <20261129133911.GK774860@unreal>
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
In-Reply-To: <20261129133911.GK774860@unreal>

On Sun, Nov 29, 2026 at 03:39:11PM +0200, Leon Romanovsky wrote:
> On Sun, Nov 29, 2026 at 08:36:01AM -0500, Sasha Levin wrote:
> > On Sun, Nov 29, 2026 at 03:13:17PM +0200, Leon Romanovsky wrote:
> > > On Fri, Nov 27, 2026 at 09:18:34AM +0000, Lorenzo Stoakes (ARM) wrote:
> > > > +cc Laurent who is probably interested in this and AI policy stuff in general.
> > >
> > > <...>
> > >
> > > > P.S. I see you have cc'd (what I assume are) a list of interested parties/those
> > > > who contributed AI-related documentation, as a member of both of those cohorts,
> > > > could I ask to be included going forwards please? :)
> > >
> > > Just subscribe to workflows@vger.kernel.org. It's all about AI these days.
> >
> > I can ask helpdesk@ to create a ai@ mailing list if folks are interested.
>
> I personally fine with workflows@, IMHO this is the right place to talk about AI too.

As long as all the AI stuff lands there then fine.

But there really has to be I think a bit of a mentality shift here.

It feels like there's a 'here is how it'll be done' mentality, whether
originating from individuals like Sasha, or the MS, or the TAB, and then when
stuff is posted to the list it feels like an uphill struggle to push back.

Getting changes to the 'generated content' docs was a nightmare [0], my 2025 MS
topic submission [1] originating out of a not really hugely fruitful (similar)
doc discussion in [2] resulted in a session in which neither I nor the other
submitter of an AI topic was involved, even the (original) work around changing
Assisted-by ([3]) felt difficult.

And of course the recent change to Assisted-by ([4]) was a pre-determined MS
thing, albeit I agreed with it.

The general sense is not one of community engagement, it's more like people
being irritated by the community :)

Without a shift on that I think I'm just going to run out of masoch ^W patience
on this stuff personally.

I'm basing my feedback in this thread in good faith based on my real-world
experience dealing with this stuff, similarly elsewhere. That I think is
important whether we agree or not on how we do things.

--
Cheers, Lorenzo

[0]: https://lore.kernel.org/workflows/1e982055-47c2-43d1-a919-93b3e59f2ed0@lucifer.local/
[1]: https://lore.kernel.org/ksummit/e3188fe2-4b6c-4cb2-b5ae-d36c27de6832@lucifer.local/
[2]: https://lore.kernel.org/all/7e7f485e-93ad-4bc4-9323-f154ce477c39@lucifer.local/
[3]: https://lore.kernel.org/workflows/20260701-work-coding-assistants-v1-1-a20a94d1d606@kernel.org/
[4]: https://lore.kernel.org/workflows/20261009083137.3-1-sashal@kernel.org/
