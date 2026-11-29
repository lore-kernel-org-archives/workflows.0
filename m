Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959554;
	b=MQ7yTWXJgRACKGqgBr04t6teHj5vwDYneJ+0RS3IZmtFdLMh4lM9QAROj1dHM1R2VbaM
	 8njh/5W0vVEwYQ91HN6Qk6sneLhwcXigNqOzX93A+lFV3nYYc7GprgpxXj7HHoOH+m9rG
	 JPLzllZnak6huzcfHSxtjhrB4rzaY50ClnvUC0HfoTB/LBnPdsfqsXXcDlEFJZp0iyhTI
	 E1VEghIARVMq5RLrg7jj1l4/ocnfXHt+YMl4pj3x232sSQ8TlQoQ45T/36wr6DJP921Rj
	 VcqHIFeUyumrAOSu5GoV/pj2ELMd4Dmi+mY9P/tAbD6oIMc8Zt3y9fTnf+tywKSQgfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959554;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IPK6NiTqW4IQdmIC0SEraI2nqExtIOmfXNVa3yu7aYA=;
	b=PTUp6SCN1j8CiI3MvDeufop47guzVTYrrMx345K2YtYAOf0MP80KijMN01e/XbV03u+z
	 dNdLaSynWgvfQZLst1ogISz4+yL8At8tZm36LHf/U1mrlmcQZzrhz3Wact6WtBPGcYjtU
	 NMkOLJtsqz3L3IPk8gd0JdIz27sodBipG3zUiB3b52GLMOwG0EjHTje3Eq9kaAqtXdNvD
	 rvaZuoRA/2FcHxTtUevrtXl+VJRGW0TFyYTrqtk43xBWhEEi0o6YoDpLE9Ez00oGfPudG
	 7LcrECyxWYhqgr66OUGybKjwzwEIZVjuTpOBHJe+PsqauEnG/ZfPhO79DQRxUqZ4P8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMxrWEMq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3196C606A329;
	Sun, 29 Nov 2026 13:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMxrWEMq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 588B81F000C1;
	Sun, 29 Nov 2026 13:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795959553;
	bh=IPK6NiTqW4IQdmIC0SEraI2nqExtIOmfXNVa3yu7aYA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WMxrWEMqSl8tn3xnhLqlXR1Uhcio8+yavjeVD+zviIpem3XmEqEksPU/7U90oBBMS
	 br56lZfy+DGueuFug4pw9LBpl8YznfxM2kFcAsIUX4TMAZN3AIyYF6fRRifXYbaCiz
	 KP2Tvq7CtFKnBFav8JpCkwHIIfCBU53ShaLVBvTIwwbTEPioZm7ufY5S1JaiCutS1P
	 qyP96qW+ZxIHsr1ooZzIWYNeUUe0fMhbNIG2+SVHiwewComjRDSVFuu1Vifb3MYfMQ
	 OqDh3UZG/HYv406vOJJo0Q5RqY4/7679AiEDOvoamFWjRzIH6l5+SN4fESOgi7XAbT
	 RTe+ggl1gDE1A==
Date: Sun, 29 Nov 2026 15:39:11 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Willy Tarreau <w@1wt.eu>, Mark Brown <broonie@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Marc Zyngier <maz@kernel.org>, Eric Dumazet <edumazet@google.com>,
	Hans de Goede <hansg@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
	Jonathan Cameron <jic23@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Theodore Ts'o <tytso@mit.edu>, David Hildenbrand <david@kernel.org>,
	Security Officers <security@kernel.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs
 and a cover letter
Message-ID: <20261129133911.GK774860@unreal>
References: <20261126171926.2766137-1-sashal@kernel.org>
 <20261126171926.2766137-2-sashal@kernel.org>
 <cf3596c6-742e-49c1-a90b-941d300d0b4a@kernel.org>
 <20261127014955.GBawjhw2j2YEUeiG1G@fat_crate.local>
 <awjopqoCJqwChwnF@laps>
 <awlCy3vDs0fKx1ku@gremlin>
 <20261129131317.GI774860@unreal>
 <awwqQQ61mfpfOlmv@laps>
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
In-Reply-To: <awwqQQ61mfpfOlmv@laps>

On Sun, Nov 29, 2026 at 08:36:01AM -0500, Sasha Levin wrote:
> On Sun, Nov 29, 2026 at 03:13:17PM +0200, Leon Romanovsky wrote:
> > On Fri, Nov 27, 2026 at 09:18:34AM +0000, Lorenzo Stoakes (ARM) wrote:
> > > +cc Laurent who is probably interested in this and AI policy stuff in general.
> > 
> > <...>
> > 
> > > P.S. I see you have cc'd (what I assume are) a list of interested parties/those
> > > who contributed AI-related documentation, as a member of both of those cohorts,
> > > could I ask to be included going forwards please? :)
> > 
> > Just subscribe to workflows@vger.kernel.org. It's all about AI these days.
> 
> I can ask helpdesk@ to create a ai@ mailing list if folks are interested.

I personally fine with workflows@, IMHO this is the right place to talk about AI too.

Thanks

> 
> -- 
> Thanks,
> Sasha
> 
