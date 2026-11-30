Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050541;
	b=xkD9ru2JHG8Up11L5P9IufpYLwzkT5X51kiwhTbtoOt6AH82xsLQmkJH4Ieu5RxmQIio
	 5dzzgyJe6VEu7FCKJs5sWOfqLHKsIf4XKK4akFukHuuNEHhhiwrXwfcnZJ+1BizzWkftM
	 3/nwwMy/tY8opJhLgWCs+p3YbtAgTtUscbfILO5jkz3ZyIaAHsxeTqgXgMyDKt7q7kYhI
	 4e0VALUz7pjdSC7B7Orw/gHXnkExwjzc3Q2+cWCYQUdUTctEn6eRF9n6Sa+emDOAgYMby
	 tZ6vCehi94qGGy8TfIpa+CMNfynUf7jIiqwnEpNMOhE5QvNG9ECBdO+J7rf9X2kOvNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050541;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Rr9o4SbrifjUHq8LAlaS876skH0ytNUAZsAYML2si7M=;
	b=TYL8M0ECrQhYlSxces7XIqEllzN45wgOcxbcMVA7/iUp+k9kExyrbxN0b9HvBMEjIA6N
	 p1MASIk3riJBYj+v+LI7XvI06KPMLG48ppQSZumg2+LgARdyijIGlvyMS5nuLj+4pG5I9
	 slnsbdmvMLQaFvDVgrmwx8PN57zDWF3nIGFf3m9rsggYdD8J8ApRIy1v7x86j6fqGrm7I
	 hoGJI6aSOPcii/jRyzx4ncGEsKY5GeLt9fh1AxxjtAZI8nx2KfFTUby6THBh5uiyxQ1h0
	 +nC9B0AtarLN0FfAO6tdXmImVQKUaVh4Mw0rbFRdqH3EYxRc+sW+GJWaWkqtxdGjm5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K/IET6sK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F5F606A32C;
	Mon, 30 Nov 2026 14:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/IET6sK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A54BE1F00931;
	Mon, 30 Nov 2026 14:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050540;
	bh=Rr9o4SbrifjUHq8LAlaS876skH0ytNUAZsAYML2si7M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K/IET6sK6eAHfL8ePNvZ+XLcDWe7eaFsryC6KRBmpqDZSRe2lrB5scyRUlItcUJeH
	 p6ldDsOAUr3TWRVleXgr3R9UFb2tizLXEDFK8j3/1L7jllcBjGFwVkjh/JxNQWIAKn
	 wPGm7SZvaCZL7uZhZU/UPQT85PapJ4QoN1yqp8+gB2AkQRNS+SCoENMuAokwyJ9Zwc
	 ZKf5Vhhs3DVg9Bi6ZU7tqF4oeVyfFMpfSlxYZhbcRLWxGhxE7gjuGJaXuuXPMGESSW
	 q3ykqsftaCF4PZswc2n3aN3PWsM+LCOPQvbUlubaQa36sIuPc/WrazHnz+Pnt5Fqn6
	 hN1aY6Rk0dhcQ==
Date: Mon, 30 Nov 2026 14:55:31 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Leon Romanovsky <leon@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Willy Tarreau <w@1wt.eu>, Borislav Petkov <bp@alien8.de>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Mark Brown <broonie@kernel.org>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, Marc Zyngier <maz@kernel.org>, 
	Eric Dumazet <edumazet@google.com>, Hans de Goede <hansg@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
	Jonathan Cameron <jic23@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Theodore Ts'o <tytso@mit.edu>, 
	Security Officers <security@kernel.org>, workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs
 and a cover letter
Message-ID: <aw2OIXylx-udNiyl@gremlin>
References: <20261127133756.455469-1-sashal@kernel.org>
 <awmJ2c87NSDjtSwp@gremlin>
 <20261127143124.1039470-1-sashal@kernel.org>
 <awmU4L01OH9kWEVv@gremlin>
 <20261127153902.1320179-1-sashal@kernel.org>
 <awmrvCPm6ZI7Yd7_@gremlin>
 <20261127165951.1741013-1-sashal@kernel.org>
 <aw1q05t0GOw_v9kt@gremlin>
 <aw2Kb9LzRwYzTn4N@laps>
 <20261130145245.GC31440@unreal>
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
In-Reply-To: <20261130145245.GC31440@unreal>

On Mon, Nov 30, 2026 at 04:52:45PM +0200, Leon Romanovsky wrote:
> On Mon, Nov 30, 2026 at 09:38:39AM -0500, Sasha Levin wrote:
> > On Mon, Nov 30, 2026 at 12:40:31PM +0000, Lorenzo Stoakes (ARM) wrote:
> > > (Sigh, I guess I got dragged back into this... maybe I'll regret it :)
>
> <...>
>
> > > You're adding more work by doing that, also where we want cover letters for >1
> > > patch, you're now making the _key_ means of getting a gist of the series
> > > actively worse.
> > >
> > > So again, please, don't do that.
> >
> > Cool, if there's a strong objection to the cover letter approach, let's figure
> > out some other way to make it better.
>
> Somehow, we survived the pre-AI era without long cover letters for
> individual patches or even entire series. I wonder why that should
> be different in the AI era.
>
> I think we can all agree on the following:
> 1. Less text is better.
> 2. No to AI prose, but yes to a function ladder.
> 3. Don't hide basic information.
>
> Even these three items will significantly improve our lives. We can tailor
> additional guidelines later.

It's funny that you are the cited counter-example and yet seem to be saying the
same thing as me :)

Yes to all this. No to the patch as-is.

I think the correctness bit and the succinctness bit should be separate patches
also.

--
Cheers, Lorenzo
