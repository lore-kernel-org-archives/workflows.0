Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917893;
	b=j/T8l8v5vUVHx9/2UBq7KKbt8FdJDebWRdbz6V4E9g6ppW0XahtAXChuGuGCmJM1rb3y
	 qUhgbYNCWsI/XozzbUpjuSsCpgN6lvfL5+phynyCi2BgJ3oxWRSbITfr6Z/0fkrKoYGUW
	 snly7VSnQCVzfYLTknYCYlb3nqoJ2dA91KTQFHUgBvSfl97M34zO9hAeLPbqFWs6i0LdA
	 sbwTrF9jszKfz+RymSjCFur8tErgit/PZJVUaIbkwxtVLj/Ajg2ERiDIPWFcS+UKfEQLX
	 QbLYEki7pghP+nmnMD6ogpetPlkTuwDi5Mfg8Yub9xdjDkWs1T541wUCa8t/Us1KAug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917893;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vXxXYQYkiAwWd31rpVP6mNiSC44+P8a/wuba1T5nmBI=;
	b=aov5bMOeVRr06vS5MIyhPQvl4J1L5+5UwjlGg7uLBQ/TTJBoLiRcgtUiWlya4gNB8AQX
	 TE5o5kXcxvbHOxeE6cIupBSq/a/qUPowVeuiKc7ytPKGU3pWJ11cN10ZDu2upJMsRKogQ
	 fJsPZWwFqve2wim3NxIuH5Rv6TFQMXi5Od611fTbsvXvCU8rJ5Hh6HuoBodZM3+7hI29V
	 cvP/F2D3hTScOqAYWOd1WS3dKnESdftbNz7+OZmZ/Y80BKcLZ5gAJM+Mvhs8t7OYLolcc
	 co00+jR6gEj0hdW2K0kjNvL1fMGDU0yIlit3/Zhki6h2wPrKXdzQYhbZR6DNY806dfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpnJ0ZN2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EB4606A31D;
	Thu, 10 Dec 2026 15:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpnJ0ZN2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43B631F0092B;
	Thu, 10 Dec 2026 15:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917893;
	bh=vXxXYQYkiAwWd31rpVP6mNiSC44+P8a/wuba1T5nmBI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KpnJ0ZN2sEYSiRSPhZlf+cM+0pe0amByJ7bne7BpT6BFyeEsu9/oz3ZPDn36gsJBj
	 JzNMObR8Lyv7TzzBtp8YsyhEohV8DdUockVvHwmzS6KSXib2mjhXs9/RscBaBeUa/u
	 EwRkOCmQVduwpxhorcpbQhfxsM5TuHzR6l8AdSI6uHDLa/0eUn24yQqQrGnDa3btaU
	 yYqXVo1PsECnfJBSgMP9HGzgIhDLbJkLBYOV+jnW+DSMV5l+iHLe/0ZYGdjyyPIYjp
	 7fEeJ7G3fFg3uENEv+3U6+83DMB5J23g1lkOsQpiF3Kz3ooKI6tI/jX6wZ87b1s2I5
	 nIXdH4HEazYbw==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xbgQc-00000008zJC-3wxl;
	Thu, 10 Dec 2026 16:51:30 +0100
Date: Thu, 10 Dec 2026 16:51:30 +0100
From: Johan Hovold <johan@kernel.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Jonathan Corbet <corbet@lwn.net>, security@kernel.org,
	Willy Tarreau <w@1wt.eu>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] docs: security-bugs: add key points section
Message-ID: <axrKglRxEK0Hw5At@hovoldconsulting.com>
References: <20261210101755.2043272-1-johan@kernel.org>
 <CAMuHMdX-8SQqgJd-dM6C2H1qJsDHgek=JNWMkbfxPimi2QcnuQ@mail.gmail.com>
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
In-Reply-To: <CAMuHMdX-8SQqgJd-dM6C2H1qJsDHgek=JNWMkbfxPimi2QcnuQ@mail.gmail.com>

On Thu, Dec 10, 2026 at 11:26:48AM +0100, Geert Uytterhoeven wrote:
> On Thu, 10 Dec 2026 at 11:19, Johan Hovold <johan@kernel.org> wrote:

> > Add an introductory key points (tl;dr) section to highlight some
> > important but commonly overlooked instructions when reporting potential
> > security issues.

> > +Key points (tl;dr)
> 
> Upper-case "TL;DR" is more common.

I didn't scan the whole internet, but wikipedia and a couple of
well-known dictionaries list both forms.

Johan
